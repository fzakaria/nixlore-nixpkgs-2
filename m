From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk, sgx-psw: improve samples
Date: Mon, 10 Jan 2022 10:44:30 +0000
Message-ID: <153237.c1008746154@nixpkgs.nixlore.dev>
In-Reply-To: <153237@nixpkgs.nixlore.dev>
References: <153237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153237#issuecomment-1008746154
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look!

> I am using the mainline sgx kernel driver
> but my system somehow does not create those character devices.

I cannot quite understand what's happening. I suppose something's not working properly with regard to the setup of the SGX devices on your machine; both `/dev/sgx_enclave` and `/dev/sgx_provision` should exist if you're using the in-tree Linux SGX kernel driver.

> Here is the strace output:
> 
> https://dl.thalheim.io/c4uivVoPbawekUjR-0MXhg/strace.txt

Apparently, although the in-tree Kernel driver uses the flat paths `/dev/sgx_*`, the SGX SDK/PSW seems to look for the enclave device within `/dev/sgx/*` only. According to your strace, the SDK doesn't try opening `/dev/sgx_enclave`:

```
25617 openat(AT_FDCWD, "/dev/sgx/enclave", O_RDWR) = -1 ENOENT (No such file or directory)
25617 openat(AT_FDCWD, "/dev/isgx", O_RDWR) = -1 ENOENT (No such file or directory)
25617 openat(AT_FDCWD, "/dev/sgx", O_RDWR) = -1 ENOENT (No such file or directory)
```

I can confirm this on my machine and also in the source code:

https://github.com/intel/linux-sgx/blob/2ee53db4e8fd25437a817612d3bcb94b66a28373/psw/urts/linux/edmm_utility.cpp#L102-L108

This is an issue as systemd decided to not provide a symlink (which seems like a sane choice): https://github.com/systemd/systemd/pull/18944#issuecomment-795675952. As we do not install the [udev rules packaged with `sgx-psw`](https://github.com/intel/linux-sgx/blob/2ee53db4e8fd25437a817612d3bcb94b66a28373/linux/installer/common/libsgx-enclave-common/91-sgx-enclave.rules) (see https://github.com/NixOS/nixpkgs/pull/148593#issuecomment-988799570), we also do not create any symlink even if the AESM service is enabled; creating an SGX enclave should be possible without AESM anyways. On Debian/Ubuntu, Intel advises to depend on `libsgx-enclave-common` which would install the same udev rules.

I'm going to open an upstream issue if you share my analysis. I'm not sure how to tackle this issue in the meantime. A `tmpfiles` rule would do the job:

```nix
{
  systemd.tmpfiles.rules = [
    "L /dev/sgx/enclave - - - - /dev/sgx_enclave"
  ];
}
```

**Edit:** opened an upstream issue: https://github.com/intel/linux-sgx/issues/772

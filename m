From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk, sgx-psw: improve samples
Date: Mon, 10 Jan 2022 01:31:52 +0000
Message-ID: <153237.c1008477974@nixpkgs.nixlore.dev>
In-Reply-To: <153237@nixpkgs.nixlore.dev>
References: <153237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153237#issuecomment-1008477974
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using the mainline sgx kernel driver
but my system somehow does not create those character devices.
So I add the following:

```
  systemd.tmpfiles.rules = [
    "c /dev/sgx_enclave 777 root root - 10:56"
  ];
```

This allows aesmd to start:

```
Jan 10 02:19:16 turingmachine systemd[1]: Starting Intel Architectural Enclave Service Manager...
Jan 10 02:19:16 turingmachine systemd[1]: Started Intel Architectural Enclave Service Manager.
Jan 10 02:19:16 turingmachine aesm_service[2555]: The path of system bundle: System Bundle
Jan 10 02:19:16 turingmachine aesm_service[2555]: ecdsa_quote_service_bundle_name:2.0.0
Jan 10 02:19:16 turingmachine aesm_service[2555]: epid_quote_service_bundle_name:2.0.0
Jan 10 02:19:16 turingmachine aesm_service[2555]: le_launch_service_bundle_name:2.0.0
Jan 10 02:19:16 turingmachine aesm_service[2555]: linux_network_service_bundle_name:2.0.0
Jan 10 02:19:16 turingmachine aesm_service[2555]: pce_service_bundle_name:2.0.0
Jan 10 02:19:16 turingmachine aesm_service[2555]: quote_ex_service_bundle_name:2.0.0
Jan 10 02:19:16 turingmachine aesm_service[2555]: system_bundle:4.0.0
```

However the hardware test don't quite work:

```
sudo strace -o /tmp/strace.log -f $(nix-build -A sgx-sdk.runTestsHW)/bin/run-tests-hw
*** Running test Cxx11SGXDemo-HW ***

[get_driver_type /build/source/psw/urts/linux/edmm_utility.cpp:111] Failed to open Intel SGX device.
Info: Please make sure SGX module is enabled in the BIOS, and install SGX driver afterwards.
Error: Invalid SGX device.
Enter a character before exit ...
```

Sgx is enabled in BIOS on my thinkpad x13 (Intel(R) Core(TM) i7-10510U CPU @ 1.80GHz)

```console
$ uname -a
Linux turingmachine 5.15.11-zen1 #1-NixOS ZEN SMP Tue Jan 1 00:00:00 UTC 1980 x86_64 GNU/Linux
$ dmesg | grep sgx
[    0.508793] sgx: EPC section 0xa0200000-0xa5f7ffff
```

Here is the strace output:

https://dl.thalheim.io/c4uivVoPbawekUjR-0MXhg/strace.txt

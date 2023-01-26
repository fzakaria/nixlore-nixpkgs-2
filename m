From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup is broken when used with tpm2
Date: Thu, 26 Jan 2023 06:59:36 +0000
Message-ID: <167994.c1404621954@nixpkgs.nixlore.dev>
In-Reply-To: <167994@nixpkgs.nixlore.dev>
References: <167994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1404621954
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to check the test now, but what I noticed some time ago, that `systemd-cryptsetup` broke again:
```
[root@nixps:~]# systemd-cryptenroll --tpm2-device=list
PATH        DEVICE     DRIVER
/dev/tpmrm0 STM0125:00 tpm_tis

[root@nixps:~]# systemd-cryptenroll --tpm2-device=auto /dev/disk/by-uuid/2f7823b9-9e81-4813-8721-55e5000f2c7f
TPM2 driver name 'device' not valid, refusing.
```
it seems like [this](https://github.com/ymatsiuk/nixpkgs/blob/fd9ccbb197b3aa8b97d8372ffd81e27e597cedae/pkgs/os-specific/linux/systemd/default.nix#L275) has stopped working

Edit: the test is failing due to the same issue ☝🏻 
```vm-test-run-systemd-cryptenroll> (finished: must succeed: echo -n lukspass | cryptsetup luksFormat -q /dev/vdb -, in 11.04 seconds)
vm-test-run-systemd-cryptenroll> machine: must succeed: PASSWORD=lukspass systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb
vm-test-run-systemd-cryptenroll> machine # TPM2 driver name 'device' not valid, refusing.
```

> ```
> SWTPM_NVRAM_StoreData: Error (fatal) opening /build/tmppwhki02q/TMP2-00.permall for write failed, No such file or directory
> ```
☝🏻  looks like a race condition to me, might that be that the state directory disappeared before the swtpm process dies?
I ran a simple test hardcoding the swtpm state directory and was not able to reproduce this error anymore.

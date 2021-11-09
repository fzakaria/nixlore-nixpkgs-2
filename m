From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing_bcachefs, bcachefs-tools: upgrade
Date: Tue, 09 Nov 2021 17:25:43 +0000
Message-ID: <144930.c964369496@nixpkgs.nixlore.dev>
In-Reply-To: <144930@nixpkgs.nixlore.dev>
References: <144930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144930#issuecomment-964369496
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails for me with "No space left on device".

```
building '/nix/store/k3mxcaymrf1nmsl621anvz1qq1phf890-linux-5.15.1-bcachefs-unstable-2021-11-06.drv'...
builder for '/nix/store/k3mxcaymrf1nmsl621anvz1qq1phf890-linux-5.15.1-bcachefs-unstable-2021-11-06.drv' failed with exit code 2; last 10 log lines:
  /nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ld: drivers/md/raid10.ko: final close failed: No space left on device
  make[2]: *** [../scripts/Makefile.modfinal:59: drivers/md/raid10.ko] Error 1
  objcopy: drivers/md/stCIebuz[.debug_str]: No space left on device
  objcopy: drivers/md/stCIebuz[.BTF]: No space left on device
  btf_elf__write: failed to add .BTF section to 'drivers/md/md-mod.ko': 2!
  Failed to encode BTF
  make[2]: *** [../scripts/Makefile.modfinal:59: drivers/md/md-mod.ko] Error 1
  make[2]: *** Deleting file 'drivers/md/md-mod.ko'
  make[1]: *** [../scripts/Makefile.modpost:140: __modpost] Error 2
  make: *** [../Makefile:1783: modules] Error 2
note: build failure may have been caused by lack of free disk space
cannot build derivation '/nix/store/p8qwapf26vykg93919nxjizabb9apc7r-firmware.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mqv3lnfmjky4d3hssb0r2a1yxgn4yqp3-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ih68dhz0si73imlgn5xj79bc53p3zzx7-linux-5.15.1-bcachefs-unstable-2021-11-06-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5g4xsj447xajc6jg22n3w0085gxhgw90-etc-nixos.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hc3j5llgiaq86bzn0pr90q51sbpy7v2h-linux-5.15.1-bcachefs-unstable-2021-11-06-modules-shrunk.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zchyscrq8nvxpkqd24aacyxw9y63v4gq-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s3yz0xrhz1lvcsgxmmpaqfqs7ihz4a56-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2mq727vsld4xm93z6rwh2nzw9kqr9fq3-initrd-linux-5.15.1-bcachefs-unstable-2021-11-06.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bp7vfqm8rv3bp2mnyjis4h8k22wx2vy1-nixos-system-machine-21.11pre-git.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/va33q7xxwyxw2mh280hpjh01330lblhr-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/igjwfcwzrskl0v35vbv6c1csl33f78k8-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/65m27kdm9af5rpfqgs9b3j2cp87q9wyb-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xzyfx888b4hljvh4bc0qq1d72zbcfjzb-nixos-test-driver-bcachefs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n1c5nccpxwililjszf96r3lpcwp3i8bz-vm-test-run-bcachefs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bfkcd96fazbmdzv9xa0vfpm7c7f3yqm7-review-shell.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bfkcd96fazbmdzv9xa0vfpm7c7f3yqm7-review-shell.drv' failed
```

Since ofborg ran the test sucessfully, i think it's good to merge.

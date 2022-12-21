From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation/bootspec: fix document output path
Date: Wed, 21 Dec 2022 23:02:29 +0000
Message-ID: <207157.rc1054919826@nixpkgs.nixlore.dev>
In-Reply-To: <207157.rc1054890630@nixpkgs.nixlore.dev>
References: <207157@nixpkgs.nixlore.dev> <207157.rc1054890630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207157#discussion_r1054919826
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -96,6 +96,7 @@ in {
>    blockbook-frontend = handleTest ./blockbook-frontend.nix {};
>    blocky = handleTest ./blocky.nix {};
>    boot = handleTestOn ["x86_64-linux" "aarch64-linux"] ./boot.nix {};
> +  bootspec = handleTestOn ["x86_64-linux" "aarch64-linux"] ./bootspec.nix {};

```
error: builder for '/nix/store/hnazyp7qdy2y9ybggh90cdgbssmibwwf-nixos-boot-disk.drv' failed with exit code 1;
       last 10 log lines:
       > Creating new GPT entries in memory.
       > The operation has completed successfully.
       > mkfs.fat 4.2 (2021-01-31)
       > Hidden (32) does not match sectors (63)
       > insmod: ERROR: missing filename.
       > insmod: ERROR: missing filename.
       > insmod: ERROR: missing filename.
       > updating GRUB 2 menu...
       > cannot copy /nix/store/bhwwg3fxq9h5fmvjbgrm0rdvjd64hliw-initrd-linux-5.15.83/initrd to /boot/kernels/bhwwg3fxq9h5fmvjbgrm0rdvjd64hliw-initrd-linux-5.15.83-initrd.tmp: No space left on device
       > [  866.799073] reboot: Power down
       For full logs, run 'nix log /nix/store/hnazyp7qdy2y9ybggh90cdgbssmibwwf-nixos-boot-disk.drv'.
error: 1 dependencies of derivation '/nix/store/375gl7c1ckw0g5xg4dr6975rii2gzhfm-run-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v8vgby2gn4sxx1lmajz60w2b1312h085-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9lsp0dkb1q22diq0w7scpsk85mnlic0q-nixos-test-driver-legacy-boot-with-bootspec.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ha354wwziksns1xivczrynd0hy6h8yn1-vm-test-run-legacy-boot-with-bootspec.drv' failed to build
error: build of '/nix/store/0q1wlr77xxsrbprz6s4m59zcpyl0lp8d-vm-test-run-systemd-boot-with-bootspec.drv', '/nix/store/20w40lqwkqhaa627f9iq506gdxl70jkb-vm-test-run-bootspec-with-specialisation.drv', '/nix/store/ha354wwziksns1xivczrynd0hy6h8yn1-vm-test-run-legacy-boot-with-bootspec.drv', '/nix/store/if6dzhhaaa5n1d6qpmv4v5a849s88fab-vm-test-run-bootspec-with-extensions.drv', '/nix/store/s2c5w84jmi0x46lnk5g5qcvqvh3y7qxv-vm-test-run-grub-with-bootspec.drv' failed
```

Same-ish issue when building it locally; I'll just put it x86_64-linux only...

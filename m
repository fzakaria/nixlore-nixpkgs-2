From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils: can't build
Date: Sat, 05 Feb 2022 22:34:21 +0000
Message-ID: <158022.c1030709329@nixpkgs.nixlore.dev>
In-Reply-To: <158022@nixpkgs.nixlore.dev>
References: <158022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158022#issuecomment-1030709329
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I have a similar problem, just not with `dd` but maybe they are related?~

```console
$ sudo nixos-rebuild --upgrade boot --max-jobs 1 --cores 1
...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/v4l_id...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/cryptsetup-askpass...
patchelf: not an ELF executable
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/scsi_id...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/cryptsetup...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/busybox...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/cdrom_id...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/fido_id...
testing patched programs...
hello world
249
builder for '/nix/store/2r64adzqd1k0i1i0vm6my1hz6cppw35k-extra-utils.drv' failed with exit code 1
building '/nix/store/46n1dhnfdsdxz6vii81pjcnwbrd26h2c-asound.conf.drv'...
cannot build derivation '/nix/store/apj1ffz3djqy33rsj2idkvam1v405yzy-stage-1-init.sh.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x7a1m81ydyngiaaqq9qlfhgih9xacywz-initrd-linux-5.10.95.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/974jis60gh4mcap0hkkcr1k96rfsgmr0-nixos-system-NAME-21.11.335733.f6ddd55d5f9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/974jis60gh4mcap0hkkcr1k96rfsgmr0-nixos-system-NAME-21.11.335733.f6ddd55d5f9.drv' failed
```

~I updated the system on 2022-01-15 for the last time:~

```console
[user@system:~]$ nix-shell -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.90, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(user): `""`
 - channels(root): `"nixos-21.11.335733.f6ddd55d5f9"`
```

~Rolling back the channel to 2022-01-15 (`"nixos-21.11.335130.386234e2a61"`) works for the rebuild (of the old version). On another machine that saw more updates in-between this works:~

```console
[user@system2:~]$ nix-build /nix/store/2r64adzqd1k0i1i0vm6my1hz6cppw35k-extra-utils.drv --no-out-link --check
...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/fido_id...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/mdadm...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/busybox...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/e2fsck...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/systemd-sysctl...
patching /nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils/bin/tune2fs...
testing patched programs...
hello world
249
mdadm - v4.1 - 2018-10-01
cryptsetup 2.4.3
/nix/store/9lb8886s5rprb91675i7pp3phphc5mxz-extra-utils
```

Edit: Sorry for the noise. My problem was unrelated; I had a [Nix store corruption](https://nixos.org/manual/nixos/stable/#sec-nix-store-corruption) and fixed it with

```console
$ sudo nixos-rebuild boot --repair --upgrade
```

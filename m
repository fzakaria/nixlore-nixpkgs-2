From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails on Raspberry Pi 3 B
Date: Mon, 04 Apr 2022 13:42:03 +0000
Message-ID: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When rebuilding NixOS on my Raspberry Pi 3 B, the rebuild errors and fails to complete, seemingly due to `xsltproc` segfaulting.
This also occurs with a freshly downloaded SD image on a different Raspberry Pi 3 B.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download SD image from https://hydra.nixos.org/build/171846215
2. `dd` image onto an SD card, plug it and peripherals into a Raspberry Pi 3 B and power up
3. `$ sudo -i`
4. `# nixos-generate-config`
5. `# nixos-rebuild boot --upgrade`
6. The build fails with the following log:

```console
[root@nixos:~]# nixos-rebuild boot --upgrade
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/7mfb7hm7cf9m8qqkql2ps91hls67ss48-dbus-1.drv
  /nix/store/bvj4xipsym258k17xg3d6764pxl5465a-unit-dbus.service.drv
  /nix/store/b7r2n95xkl92hwhbxhb43azbmg6y8ac3-user-units.drv
  /nix/store/lnhh6vibfwsnhp531crggi70bj4k5vbh-unit-dbus.service.drv
  /nix/store/bj9rkfqbilwgaa7vn7gcq25702aazk58-system-units.drv
  /nix/store/cj9r6c285pcj7fbm0fc663fxnm3l98sj-etc.drv
  /nix/store/4jrilbxbwan3hdmr9j4hbha0k26lf9kf-nixos-system-nixos-21.11.336820.af0a9bc0e53.drv
building '/nix/store/7mfb7hm7cf9m8qqkql2ps91hls67ss48-dbus-1.drv'...
/build/.attr-0: line 8:     6 Segmentation fault      (core dumped) xsltproc --nonet --stringparam serviceDirectories "$serviceDirectories" --stringparam suidHelper "$suidHelper" --stringparam apparmor "$apparmor" /nix/store/n536iaha2b8kzm7dcjiy8b4h8aijbbw6-make-system-conf.xsl /nix/store/x288da89z5bqni5b5099rpcnmz1iw0jx-dbus-1.12.20/share/dbus-1/system.conf > $out/system.conf
builder for '/nix/store/7mfb7hm7cf9m8qqkql2ps91hls67ss48-dbus-1.drv' failed with exit code 139
cannot build derivation '/nix/store/cj9r6c285pcj7fbm0fc663fxnm3l98sj-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4jrilbxbwan3hdmr9j4hbha0k26lf9kf-nixos-system-nixos-21.11.336820.af0a9bc0e53.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4jrilbxbwan3hdmr9j4hbha0k26lf9kf-nixos-system-nixos-21.11.336820.af0a9bc0e53.drv' failed
```

### Expected behavior
The rebuild completes successfully.

### Additional context
This might have started about a week ago, but I'm not entirely sure.
I tried it out on my (previously working) installation (with a 1 GiB swapfile to avoid OOM-ing),
and also on a different Raspberry Pi 3 B using a freshly downloaded SD image.

The current libxslt package seems to be based on 1.1.34, with a patch to fix a use-after-free CVE.
There is a new version of libxslt, version 1.1.35. I haven't tried it out though.

### Notify maintainers
@edolstra (since xsltproc seems to segfault)
@mweinelt (because the patch might have something to do with this?)

### Metadata
```console
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.109, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336820.af0a9bc0e53"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167181

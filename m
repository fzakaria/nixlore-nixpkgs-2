From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-ndi does not build
Date: Sat, 04 Mar 2023 22:02:01 +0000
Message-ID: <219578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219578
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
obs-ndi does not build

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add to configuration.nix:
```
(wrapOBS {
      plugins = with obs-studio-plugins; [
        obs-ndi
      ];
    })
```
2. Comply with NewTek's license and download the appropriate Linux tarball from: https://ndi.tv/sdk/
3. `nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz`
4. `nixos-rebuild switch`

### Expected behavior
obs-ndi builds

### Current behavior

Console log
[:~/Downloads] 27s % du Install_NDI_SDK_v5_Linux.tar.gz
53240   Install_NDI_SDK_v5_Linux.tar.gz
[:~/Downloads] % sha256sum Install_NDI_SDK_v5_Linux.tar.gz
00d0bedc2c72736d82883fc0fd6bc1a544e7958c7e46db79f326633d44e15153  Install_NDI_SDK_v5_Linux.tar.gz
[:~/Downloads] % nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz
path is '/nix/store/20kyvmkc9shd673fxy1rgddjg04fqv4n-Install_NDI_SDK_v5_Linux.tar.gz'
0lsiw523sqr6ydwxnikyijayfi55q5mzvh1zi216swvj5kfbxl00
[:~/Downloads] % nixos-rebuild switch
building Nix...
building the system configuration...
these 17 derivations will be built:
  /nix/store/y7vda101cq3l5xgys39px2ak33s6n84c-Install_NDI_SDK_v5_Linux.tar.gz.drv
  /nix/store/69zmj9sikwgapvn16bqz9ajpnr9j3grd-ndi-5.5.2.drv
  /nix/store/hb337jfbqilabs9iqm9pajxsxawcya25-source.drv
  /nix/store/z7ks25k55j9aqdmwml1p065aw6ldcajb-obs-ndi-4.10.0.drv
  /nix/store/s8phb72yk7gkihqzdpgd2vk5dp311x2h-obs-studio-plugins.drv
  /nix/store/mrlcmihb41v1bab7svcd6j4ada8hl5lr-wrapped-obs-studio-28.1.2.drv
  /nix/store/sp0hgyg9nmspv2zgkgpkff7jdjlvarzx-system-path.drv
  /nix/store/7w5ai9rvl2fildhczn308m3jq0gbsq5y-dbus-1.drv
  /nix/store/akrvdv6bbgp52sicvnvlcxwbavzv6rpn-unit-dbus.service.drv
  /nix/store/das8y7njmgi896pn1zgv7zzsr3hhgdcp-unit-systemd-fsck-.service.drv
  /nix/store/hmakp0h9nf9wydmqq09zy92lagx3z312-unit-accounts-daemon.service.drv
  /nix/store/vvk6y5xm7ml0cr4wj53wxrr624d31s42-unit-polkit.service.drv
  /nix/store/s6d5yylbb8cjgzwk6vyzk9kfv7vx5as5-system-units.drv
  /nix/store/qnwqip8x7iv5jg6kfv8mja2x6nz9zlvg-unit-dbus.service.drv
  /nix/store/z0f36rann9f34nfa1f3g5s5lji8y7y1q-user-units.drv
  /nix/store/qp70nx54x8kj7vbxzsxcmkq9n8nnk3iw-etc.drv
  /nix/store/j7aqkpv7nqx1jlhykk2q0k34yrdaa1r1-nixos-system-nixos-22.11.2939.96e18717904.drv
this path will be fetched (0.04 MiB download, 0.24 MiB unpacked):
  /nix/store/972c7mk1s1q5ci4wx7mk361m345ki01q-curl-7.86.0-dev
copying path '/nix/store/972c7mk1s1q5ci4wx7mk361m345ki01q-curl-7.86.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/y7vda101cq3l5xgys39px2ak33s6n84c-Install_NDI_SDK_v5_Linux.tar.gz.drv'...

***
In order to use NDI SDK version 5.5.2, you need to comply with
NewTek's license and download the appropriate Linux tarball from:

  https://ndi.tv/sdk/

Once you have downloaded the file, please use the following command and
re-run the installation:

  $ nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz

***

error: builder for '/nix/store/y7vda101cq3l5xgys39px2ak33s6n84c-Install_NDI_SDK_v5_Linux.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >
       >   https://ndi.tv/sdk/
       >
       > Once you have downloaded the file, please use the following command and
       > re-run the installation:
       >
       >   $ nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/y7vda101cq3l5xgys39px2ak33s6n84c-Install_NDI_SDK_v5_Linux.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/69zmj9sikwgapvn16bqz9ajpnr9j3grd-ndi-5.5.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z7ks25k55j9aqdmwml1p065aw6ldcajb-obs-ndi-4.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mrlcmihb41v1bab7svcd6j4ada8hl5lr-wrapped-obs-studio-28.1.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sp0hgyg9nmspv2zgkgpkff7jdjlvarzx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j7aqkpv7nqx1jlhykk2q0k34yrdaa1r1-nixos-system-nixos-22.11.2939.96e18717904.drv' failed to build

### Notify maintainers

@jshcmpbll

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.96, NixOS, 22.11 (Raccoon), 22.11.2939.96e18717904`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(aroun): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219578

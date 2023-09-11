From: "Yva1n" <Yva1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: services.networking.websockify ask for Python 2.7 even if it doesn't support it
Date: Mon, 11 Sep 2023 19:49:30 +0000
Message-ID: <254619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254619
X-GitHub-Login: Yva1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Adding this code to configuration.nix :
```nix
services.networking.websockify = {
  enable = true;
  sslCert = "/https-cert.pem"; # i've my own cert
  sslKey = "/https-key.pem";
  portMap = {
    "5959" = 5900;
  };
};
```
2. Use the command **sudo nixos-rebuild switch**
  It's asking to use 2.7 for websockify (insecure)
3. After adding it and rebuild, websockify refuse by telling that it doesn't support 2.7 :-/
4. After checking in https://search.nixos.org/packages, it seems like this package require Python 3.11 or 3.10 (I do have it on my machine).

### Build log
2.
```
building Nix...
building the system configuration...
error: Package ‘python-2.7.18.6’ in /nix/store/wm9jglj7pz881p7wxzv1a0hmbsjql0nc-nixos-23.05/nixos/pkgs/development/interpreters/python/cpython/2.7/default.nix:330 is marked as insecure, refusing to evaluate.

# then recommend to add python 2.7 as insecure by different ways
```
3.
```
building Nix...
building the system configuration...
error: websockify-0.11.0 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
### Additional context

using this tuto to access VM from Browser : https://nixos.wiki/wiki/Libvirt#Accessing_QEMU_VMs_through_Webbrowser

I've searched for were was the 2.7 marked, but couldn't find it.

### Notify maintainers

@fabaff (based on https://github.com/NixOS/nixpkgs/pull/220880)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 11 paths will be fetched (53.19 MiB download, 241.63 MiB unpacked):
  /nix/store/2jgnizza14z2mz2jfm098gbvvl4aysil-binutils-2.40-lib
  /nix/store/b634rxg4s74sj9ac6dijy8v6ssfrf390-gmp-6.2.1
  /nix/store/b7hvml0m3qmqraz1022fwvyyg6fc1vdy-gcc-12.2.0
  /nix/store/cwl4ylj9rps9alf2z51s8l32ivvc50yv-isl-0.20
  /nix/store/gqs234r2zdmlxvs6jzk8w70v68mxd62f-libmpc-1.3.1
  /nix/store/kv3p3lh74azm5z1s97xp08p6x35zq9qd-expand-response-params
  /nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0
  /nix/store/lp72fysfjmrid1zsgk4k43lg3smycgn7-mpfr-4.2.0
  /nix/store/qnjzh4b0zgdkpb9x3r3h3bnc3rhdysbx-binutils-wrapper-2.40
  /nix/store/vfdg65hiv4bwls48588msw8la7452w2q-stdenv-linux
  /nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40
copying path '/nix/store/kv3p3lh74azm5z1s97xp08p6x35zq9qd-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/b634rxg4s74sj9ac6dijy8v6ssfrf390-gmp-6.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2jgnizza14z2mz2jfm098gbvvl4aysil-binutils-2.40-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/lp72fysfjmrid1zsgk4k43lg3smycgn7-mpfr-4.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cwl4ylj9rps9alf2z51s8l32ivvc50yv-isl-0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/zkjq96ik8cbv6ijh1lylnkk2bni9qvas-binutils-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/gqs234r2zdmlxvs6jzk8w70v68mxd62f-libmpc-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/b7hvml0m3qmqraz1022fwvyyg6fc1vdy-gcc-12.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qnjzh4b0zgdkpb9x3r3h3bnc3rhdysbx-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
copying path '/nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vfdg65hiv4bwls48588msw8la7452w2q-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.05 (Stoat), 23.05.3376.4c8cf44c5b94`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254619

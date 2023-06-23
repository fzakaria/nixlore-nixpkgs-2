From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avidemux startup error, missing library (libADM_coreVideoCodec6.so)
Date: Fri, 23 Jun 2023 18:03:03 +0000
Message-ID: <239424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239424
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[avidemux](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/video/avidemux/default.nix) could not be started since a few days/weeks. (Worked well before).

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p avidemux
2. avidemux
3. message: avidemux: error while loading shared libraries: libADM_coreVideoCodec6.so: cannot open shared object file: No such file or directory

### Expected behavior
The application starts without any problems, as it does some days (and `nixos-rebuild switch --upgrade`) cycles before.

### Additional context
I sadly have no idea, since when the error occurs exactly, and why. Because the package itself wasn't touched for a while:
https://github.com/NixOS/nixpkgs/commits/nixos-unstable/pkgs/applications/video/avidemux/default.nix
and it definitely worked with this last [commit](https://github.com/NixOS/nixpkgs/commit/a5a292c7a82c694129c1045a4ee8a5078db37d71). So something other have to be changed, or it is just on my side. Hopefully someone could verify it the 'steps to reproduce' works for other people?

I searched for the missing library in the path where it seems to be missed:
"**/nix/store/4m7z30fmc4pkivr55ww84sjpqxy4gppi-avidemux-2.8.1**/bin/avidemux: error while loading shared libraries: libADM_coreVideoCodec6.so: cannot open shared object file: No such file or directory"
and found it two times:
* /nix/store/4m7z30fmc4pkivr55ww84sjpqxy4gppi-avidemux-2.8.1/lib/libADM_coreVideoEncoder6.so (symlinked from lib64)
* /nix/store/4m7z30fmc4pkivr55ww84sjpqxy4gppi-avidemux-2.8.1/lib64/libADM_coreVideoCodec6.so

### Notify maintainers
@abbradar

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.8, NixOS, 23.11 (Tapir), 23.11pre496992.e603dc5f061`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels({user}): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Thanks in advance for any support ❤️

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239424

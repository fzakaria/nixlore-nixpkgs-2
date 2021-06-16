From: "jsimonetti" <jsimonetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scudo memory allocator segfaults when upgrading from 20.09 to 21.05
Date: Wed, 16 Jun 2021 11:12:43 +0000
Message-ID: <127070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127070
X-GitHub-Login: jsimonetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running the `<nixpkgs/nixos/modules/profiles/hardened.nix>` profile, my system was unable to upgrade to 21.05.

Yesterday I wanted to upgrade my nixos server to 21.05 (from 20.09) and hit a pretty big snag.
When I tried to do a `nixos-rebuild switch` or a `nixos-rebuild boot`, the command segfaults:
```
% sudo nixos-rebuild switch
[1]    15570 segmentation fault  sudo nixos-rebuild switch
```
`dmesg` showed:
```
[  352.645196] nixos-rebuild[15576]: segfault at 668f00000000 ip 0000668f7abf09ec sp 0000750d0c3dd1e0 error 4 in ld-2.32.so[668f7abe2000+20000]
[  352.645206] Code: 03 48 03 41 08 48 c1 ea 03 85 d2 74 27 83 ea 01 48 8d 58 08 4c 8d 34 d3 eb 08 0f 1f 40 00 48 83 c3 08 4c 89 ea 4c 89 e6 89 ef <ff> 10 48 89 d8 49 39 de 75 ea 5b 5d 41 5c 41 5d 41 5e c3 90 a8 03
```
When I rolled back to the 20.09 channel, the tools work again:
```
% sudo nix-channel --list
[sudo] password for jeroen:
nixos https://nixos.org/channels/nixos-21.05-small
jeroen@vb ~ % sudo nix-channel --remove nixos
uninstalling 'nixos-21.05.1002.8db24dec536'
jeroen@vb ~ % sudo nix-channel --add https://nixos.org/channels/nixos-20.09-small nixos
jeroen@vb ~ % sudo nix-channel --update
unpacking channels...
jeroen@vb ~ % nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.39 MiB download, 1.89 MiB unpacked):
  /nix/store/7fqqkrz6m11793cw7by8wbn2q87za8ny-gnumake-4.3
  /nix/store/a9g7p6fwanw66j5djzila7ql1hky759z-bash-interactive-4.4-p23-dev
  /nix/store/m40wl6v6ayalys7l5x5iqif6qwjj1dsx-patchelf-0.12
  /nix/store/wgap303sj9zqz63gw7nqxvf4dqz2hgai-stdenv-linux
copying path '/nix/store/a9g7p6fwanw66j5djzila7ql1hky759z-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7fqqkrz6m11793cw7by8wbn2q87za8ny-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/m40wl6v6ayalys7l5x5iqif6qwjj1dsx-patchelf-0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/wgap303sj9zqz63gw7nqxvf4dqz2hgai-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.122-hardened1, NixOS, 20.09.4325.cd1febccec5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(jeroen): `""`
 - channels(root): `"nixos-20.09.4325.cd1febccec5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Rolling forward, many nix tools seem to fail:
```
% sudo nix-channel --remove nixos
uninstalling 'nixos-20.09.4325.cd1febccec5'
jeroen@vb ~ % sudo nix-channel --add https://nixos.org/channels/nixos-21.05-small nixos
jeroen@vb ~ % sudo nix-channel --update
unpacking channels...
jeroen@vb ~ % nix-shell -p nix-info --run "nix-info -m"
[1]    20540 segmentation fault (core dumped)  nix-shell -p nix-info --run "nix-info -m"
```
I managed to pinpoint this to the used memory allocator `environment.memoryAllocator.provider = "scudo";` from `<nixpkgs/nixos/modules/profiles/hardened.nix>`

**To Reproduce**
I have tried to build a `pkgs.nixosTest` to reproduce the behaviour and it appears to work. I copied in the relevant parts from `hardening.nix` manually into the test vm configuration.
```
let
  #build a 20.09 vm
  nixpkgs = fetchTarball
    "https://github.com/NixOS/nixpkgs/archive/cd1febccec5fd39336475c98cd9fd088715adb57.tar.gz";
  pkgs = import nixpkgs { };
in pkgs.nixosTest ({
  system = "x86_64-linux";
  virtualisation.writableStore = true;
  nodes = {
    server = { config, pkgs, lib, ... }:
      let
        # use nixpkgs from 21.05 to install nix-info
        newnixpkgs = fetchTarball
          "https://github.com/NixOS/nixpkgs/archive/8db24dec5368ef35657bbca14f0a3baaeefb0f88.tar.gz";
        newpkgs = import newnixpkgs { };
      in {
        environment.systemPackages = [ newpkgs.nix-info ];
        boot.kernelPackages = pkgs.linuxPackages_hardened;
        environment.memoryAllocator.provider = "scudo";
      };
  };
  testScript = ''
    start_all()
    server.wait_for_unit("multi-user.target")
    print(server.succeed("uname -a"))
    server.succeed("nix-info -m")
          '';
})
```
Results in:
```
server: must succeed: uname -a
(0.06 seconds)
Linux server 5.4.122-hardened1 #1-NixOS SMP Wed May 26 10:05:21 UTC 2021 x86_64 GNU/Linux

server: must succeed: nix-info -m
server # [   35.949319] nix-info[829]: segfault at 6d0c00000000 ip 00006d0c1cf769ec sp 00007cdf8dc951a0 error 4 in ld-2.32.so[6d0c1cf68000+20000]
server # [   35.954566] Code: 03 48 03 41 08 48 c1 ea 03 85 d2 74 27 83 ea 01 48 8d 58 08 4c 8d 34 d3 eb 08 0f 1f 40 00 48 83 c3 08 4c 89 ea 4c 89 e6 89 ef <ff> 10 48 89 d8 49 39 de 75 ea 5b 5d 41 5c 41 5d 41 5e c3 90 a8 03
```
**Expected behavior**
No segfault to occur.

**Notify maintainers**
@joachifm
@emilazy

**Metadata**
```
 nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.39 MiB download, 1.89 MiB unpacked):
  /nix/store/7fqqkrz6m11793cw7by8wbn2q87za8ny-gnumake-4.3
  /nix/store/a9g7p6fwanw66j5djzila7ql1hky759z-bash-interactive-4.4-p23-dev
  /nix/store/m40wl6v6ayalys7l5x5iqif6qwjj1dsx-patchelf-0.12
  /nix/store/wgap303sj9zqz63gw7nqxvf4dqz2hgai-stdenv-linux
copying path '/nix/store/a9g7p6fwanw66j5djzila7ql1hky759z-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7fqqkrz6m11793cw7by8wbn2q87za8ny-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/m40wl6v6ayalys7l5x5iqif6qwjj1dsx-patchelf-0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/wgap303sj9zqz63gw7nqxvf4dqz2hgai-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.122-hardened1, NixOS, 20.09.4325.cd1febccec5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(jeroen): `""`
 - channels(root): `"nixos-20.09.4325.cd1febccec5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127070

From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reference on `xgcc-*-libgcc` package
Date: Mon, 24 Apr 2023 16:56:44 +0000
Message-ID: <227981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227981
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since #209870, every package which depends on `glibc` has a dependency on `xgcc-*-libgcc`:
```bash
nix path-info -r $(nix build --print-out-paths --no-link github:nixos/nixpkgs/5f57c2e#hello)
```
```
/nix/store/03wnlvjlmnl7apj8af79l6l7293dpbkl-libunistring-1.1
/nix/store/d3w6v846k00pn3nilj14788i3mxbfsak-libidn2-2.3.2
/nix/store/inc9pp65rs7nxi3pv0mm35kj4arp9v67-xgcc-12.2.0-libgcc
/nix/store/qgfa76mgh1m1376npkwbmlsdwycl96k1-glibc-2.35-224
/nix/store/jfyz86p3fgpadwxc16gzvwar6sh42gvw-hello-2.12.1
```
As far as I can tell, there's no attribute which exposes the derivation.

For some of our systemd services running in a chroot jail, we use explicit confinement. Think `systemd.services.<name>.confinement.packages` but for the entire unit. Consider the following example systemd service which runs `hello` in a chroot jail before #209870:
```Nix
{ pkgs, lib, ... }:
{
  systemd.services.hello = {
    enable = true;
    wantedBy = [ "multi-user.target" ];
  
    serviceConfig = {
      ExecStart = lib.getExe pkgs.hello;
      Type = "oneshot";
      RemainAfterExit = true;

      DynamicUser = true;
  
      RuntimeDirectory = [ "hello" ];
      RootDirectory = "%t/hello";
      BindReadOnlyPaths = with pkgs; [
        hello.out
        glibc.out
        libidn2.out
        libunistring.out
      ];
    };
  };
}
```
Is there any way I can get a reference on `xgcc-*-libgcc` to add the package to `BindReadOnlyPaths=`? `stdenv.cc.cc.libgcc` is a dependency I'd expect but, quite frankly, I don't understand the bootstrapping of GCC well enough.

cc @amjoseph-nixpkgs who authored #209870.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227981

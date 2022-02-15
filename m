From: "L0g4n" <L0g4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Tue, 15 Feb 2022 21:16:25 +0000
Message-ID: <156739.c1040800866@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1040800866
X-GitHub-Login: L0g4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also running into this exact problem (also on ubuntu 21.10). I ran into this problem when using the rust toolchain from:
1. rustup (the rustup from nixpkgs)
2. nix-unstable
3. rust-overlay

Initially, I thought switching to the nix version of rust would help, but it does not help. I am installing it all with `home-manager`.
When running inside `nix-shell --pure -p cargo` I can not reproduce this behaviour though, just in my normal nix shell.

This is the relevant section from my `home.nix`:
```nix
{ pkgs, config, ...}:

let
  rust-overlay = fetchTarball {
    url = https://github.com/oxalica/rust-overlay/archive/master.tar.gz;
  };
in 
{
  programs.home-manager.enable = true;

  home.username = (builtins.getEnv "USER");
  home.homeDirectory = (builtins.getEnv "HOME");

  home.stateVersion = "22.05";

  nixpkgs.overlays = [ (import "${rust-overlay}") ];
  home.packages = with pkgs; [
    # rust from overlay
    rust-bin.stable.latest.default
    rust-analyzer

    cargo-release
  ];
}
```

```bash
$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.15-76051515-generic, Pop!_OS, 21.10`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(yk): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/yk/.nix-defexpr/channels/nixpkgs`
```

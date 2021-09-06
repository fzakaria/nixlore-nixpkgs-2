From: "owen-d" <owen-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Mon, 06 Sep 2021 18:39:58 +0000
Message-ID: <124308.c913807503@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-913807503
X-GitHub-Login: owen-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @jonringer (Apologies for the ping, please let me know if it's inappropriate)

## Info
I've encountered some strange behavior trying to get this to work. Steam will notably fail with the following error despite running `sudo nixos-rebuild switch --upgrade` to bump the `21.05` and `unstable` channels:
```
Error: You are missing the following 32-bit libraries, and Steam may not run:
libpipewire-0.3.so.0
```

## Alternatives

I've also tried using `unstable` and attempted to add the `pkgs.pipewire` override to both channels, like:
```
(pkgs.steam.override { extraLibraries = pkgs: [ pkgs.pipewire ]; })
```

Unfortunately, none of these approaches worked.

## Unexpected Resolution

In a surprising twist, the following does work, although I can't figure out how it's different :thinking::
```
NIXPKGS_ALLOW_UNFREE=1 NIX_PATH=nixpkgs=https://github.com/nixos/nixpkgs/archive/refs/heads/release-21.05.tar.gz nix-shell -p steam --run steam
```

## Environment

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.05.2981.1e5c35dfbc8 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(owen): `""`
 - channels(root): `"nixos-21.05.2981.1e5c35dfbc8, nixos-unstable-21.11pre312972.a51aa6523bd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

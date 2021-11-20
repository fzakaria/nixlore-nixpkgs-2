From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 00:32:20 +0000
Message-ID: <146714.rc753605614@nixpkgs.nixlore.dev>
In-Reply-To: <146714.patch.24095a994c84@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev> <146714.patch.24095a994c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#discussion_r753605614
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix b/pkgs/misc/emulators/retroarch/kodi-advanced-launchers.nix
> @@ -1,6 +1,4 @@
> -{ stdenv, pkgs, lib, cores, runtimeShell }:
> -
> -assert cores != [];

Needed to remove the assertion since it would evaluate the assertion before the override occurs.

But I tested and this works fine too:

```nix
(kodi-retroarch-advanced-launchers.override {
  cores = with pkgs.libretro; [
    snes9x
    desmume
  ];
})
```

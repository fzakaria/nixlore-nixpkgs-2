From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 19:50:14 +0000
Message-ID: <146714.rc753708099@nixpkgs.nixlore.dev>
In-Reply-To: <146714.rc753707918@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev> <146714.rc753707918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#discussion_r753708099
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
> @@ -110,5 +110,8 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      platforms = platforms.all;
>      maintainers = with maintainers; [ MP2E edwtjo matthewbauer kolbycrouch thiagokokada ];
> +    # FIXME: exits with error on macOS:
> +    # No Info.plist file in application bundle or no NSPrincipalClass in the Info.plist file, exiting
> +    broken = stdenv.isDarwin;

On `master`:

```
$ nix-build -A retroarch
error: Package ‘wayland-1.19.0’ in /Users/thiagoko/Projects/nixpkgs/pkgs/development/libraries/wayland/default.nix:107 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix build
Date: Thu, 24 Mar 2022 14:49:51 +0000
Message-ID: <165630.rc834395183@nixpkgs.nixlore.dev>
In-Reply-To: <165630.rc834386055@nixpkgs.nixlore.dev>
References: <165630@nixpkgs.nixlore.dev> <165630.rc834386055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165630#discussion_r834395183
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK31.nix b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
> @@ -19,7 +19,7 @@
>  , unicode ? true
>  , withGtk2 ? (!stdenv.isDarwin)
>  , withMesa ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
> -, withWebKit ? stdenv.isDarwin
> +, withWebKit ? false

`kicad`, for example, doesn't even work on darwin:

```
$ nix-env -f $NIXPKGS -iA kicad
installing 'kicad-6.0.2'
error: Package ‘webkitgtk-2.34.6’ in /Users/wcohen/programming/nix/nixpkgs/pkgs/development/libraries/webkitgtk/default.nix:216 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

They do note this in the derivation (https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/science/electronics/kicad/default.nix#L226-L230), so I assume that this means that getting that going would be to switch to `wxmac` instead of trying to fix `wxWidgets` using GTK on darwin

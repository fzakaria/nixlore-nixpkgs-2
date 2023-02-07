From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Tue, 07 Feb 2023 19:38:59 +0000
Message-ID: <119433.c1421342280@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-1421342280
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just in case it can be of use to anyone, I made a workaround for this issue using `bindfs`:
> 
> ```nix
> { config, pkgs, ... }:
> 
> {
>   system.fsPackages = [ pkgs.bindfs ];
>   fileSystems = let
>     mkRoSymBind = path: {
>       device = path;
>       fsType = "fuse.bindfs";
>       options = [ "ro" "resolve-symlinks" "x-gvfs-hide" ];
>     };
>     aggregatedFonts = pkgs.buildEnv {
>       name = "system-fonts";
>       paths = config.fonts.fonts;
>       pathsToLink = [ "/share/fonts" ];
>     };
>   in {
>     # Create an FHS mount to support flatpak host icons/fonts
>     "/usr/share/icons" = mkRoSymBind (config.system.path + "/share/icons");
>     "/usr/share/fonts" = mkRoSymBind (aggregatedFonts + "/share/fonts");
>   };
> }
> ```
> 
> The main trick here is that `bindfs` resolves all symlink, allowing them to be accessed without letting `/nix` into the sandbox.

This works for me. Thank you very much!!!

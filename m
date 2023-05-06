From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam beta client can't find gsettings schemas
Date: Sat, 06 May 2023 15:12:52 +0000
Message-ID: <230246.c1537162233@nixpkgs.nixlore.dev>
In-Reply-To: <230246@nixpkgs.nixlore.dev>
References: <230246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230246#issuecomment-1537162233
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to fix this by overriding steam, adding `gsettings-desktop-schemas` and setting `XDG_DATA_DIRS`:
> 
> ```nix
> # configuration.nix
> {
> # ...
>   programs.steam.package = pkgs.steam.override {
>     # Default values
>     extraLibraries = pkgs: with config.hardware.opengl;
>       if pkgs.hostPlatform.is64bit
>       then [ package ] ++ extraPackages
>       else [ package32 ] ++ extraPackages32;
> 
>     extraPkgs = pkgs: with pkgs; [
>       gsettings-desktop-schemas
>       xdg-user-dirs # Not obligatory, but steam tries to use it
>     ];
>     extraEnv = {
>       XDG_DATA_DIRS = "/usr/share";
>     };
>   };
>   # ...
> }
> ```

This worked

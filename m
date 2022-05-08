From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] waylandpp: 0.2.10 -> 1.0.0
Date: Sun, 08 May 2022 22:50:07 +0000
Message-ID: <172097.rc867551471@nixpkgs.nixlore.dev>
In-Reply-To: <172097.patch.bdfd36679c00@nixpkgs.nixlore.dev>
References: <172097@nixpkgs.nixlore.dev> <172097.patch.bdfd36679c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172097#discussion_r867551471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/waylandpp/default.nix b/pkgs/development/libraries/waylandpp/default.nix
> @@ -32,6 +33,11 @@ stdenv.mkDerivation rec {
>      "-DWAYLAND_SCANNERPP=${buildPackages.waylandpp}/bin/wayland-scanner++"
>    ];
>  
> +  # Complains about not being able to find the fontconfig config file otherwise
> +  FONTCONFIG_FILE = optional docSupport (makeFontsConf { fontDirectories = [ ]; });
> +  # Resolves the warning "Fontconfig error: No writable cache directories"
> +  XDG_CACHE_HOME = "/tmp";

Please use ``mktemp -d`` and use the output as that in a variable.

``` 
preBuild = ''
  export XDG_CACHE_HOME=$(mktemp -d)
'';
```

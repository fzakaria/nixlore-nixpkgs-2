From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 17:31:26 +0000
Message-ID: <189539.rc962184034@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962088704@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962088704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962184034
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4112,7 +4112,9 @@ with pkgs;
>  
>    jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
>  
> -  jellyfin-web = callPackage ../servers/jellyfin/web.nix { };
> +  jellyfin-web = callPackage ../servers/jellyfin/web.nix {
> +    buildNpmPackage = buildNpmPackage.override { nodejs = nodejs-14_x; };

Maybe it'd be better to have an attribute along the lines of `nodeJs` which defines the version used. 

That would make it more clear from the child derivation which version is used, and make changing it (upon a package update or something) more intuative.

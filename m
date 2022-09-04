From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sun, 04 Sep 2022 16:27:10 +0000
Message-ID: <189539.rc962339387@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962088704@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962088704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962339387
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

Ah right, I forgot other builders do it like that. Creating `buildNpmPackage14` etc sounds like a good idea 👍

Maybe `buildNpm14Package` would be better naming? I'm not entirely sure.

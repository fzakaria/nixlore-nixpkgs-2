From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirbuster: init at 1.0-RC1
Date: Mon, 04 Mar 2024 07:47:39 +0000
Message-ID: <184779.rc1510708267@nixpkgs.nixlore.dev>
In-Reply-To: <184779.patch.9a94a4244445@nixpkgs.nixlore.dev>
References: <184779@nixpkgs.nixlore.dev> <184779.patch.9a94a4244445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184779#discussion_r1510708267
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirbuster/package.nix b/pkgs/by-name/di/dirbuster/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    mkdir -p $out/share/pixmaps
> +    unzip $JAR
> +    strings com/sittinglittleduck/DirBuster/ImageCreator.class | grep iVBORw0KG | base64 -d > $out/share/pixmaps/dirbuster.png
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Perhaps we could get rid of `with lib;` and sort the attributes alphabetically?

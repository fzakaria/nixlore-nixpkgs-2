From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: add darwin support
Date: Fri, 16 Sep 2022 02:38:56 +0000
Message-ID: <190876.rc972559688@nixpkgs.nixlore.dev>
In-Reply-To: <190876.rc971930880@nixpkgs.nixlore.dev>
References: <190876@nixpkgs.nixlore.dev> <190876.rc971930880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190876#discussion_r972559688
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3287,7 +3287,13 @@ with pkgs;
> [...]
> -  cinny-desktop = callPackage ../applications/networking/instant-messengers/cinny-desktop { };
> +  cinny-desktop = import ../applications/networking/instant-messengers/cinny-desktop {
> +    inherit
> +      lib
> +      stdenvNoCC
> +      callPackage
> +      fetchurl;
> +  };

That's done to avoid a double `callPackage` (since `default.nix` calls the platform agnostic derivations with it), which can make overrides a pain IIRC.

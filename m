From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: add darwin support
Date: Thu, 15 Sep 2022 12:36:07 +0000
Message-ID: <190876.rc971930880@nixpkgs.nixlore.dev>
In-Reply-To: <190876.patch.0483e5266bdc@nixpkgs.nixlore.dev>
References: <190876@nixpkgs.nixlore.dev> <190876.patch.0483e5266bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190876#discussion_r971930880
X-GitHub-Login: SuperSandro2000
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

```suggestion
  cinny-desktop = callPackage ../applications/networking/instant-messengers/cinny-desktop { };
```

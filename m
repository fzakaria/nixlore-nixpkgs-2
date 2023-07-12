From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-cacheops: update, fix build, refactor to run all tests
Date: Wed, 12 Jul 2023 18:08:18 +0000
Message-ID: <243108.rc1261553853@nixpkgs.nixlore.dev>
In-Reply-To: <243108.patch.94e8d5f9e79f@nixpkgs.nixlore.dev>
References: <243108@nixpkgs.nixlore.dev> <243108.patch.94e8d5f9e79f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243108#discussion_r1261553853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cacheops/default.nix b/pkgs/development/python-modules/django-cacheops/default.nix
> @@ -1,27 +1,41 @@
> [...]
> -    hash = "sha256-zHP9ChwUeZJT/yCopFeRo8jSgCIXswHnDPoIroGeQ48=";
> +    hash = "sha256-Ed3qh90DlWiXikCD2JyJ37hm6lWnpI+2haaPwZiotlA=";
>    };
>  
> +  patches = [
> +    # support for funcy >2
> +    (fetchpatch {
> +      url = "https://github.com/Suor/django-cacheops/commit/b778177a1cbc776ace79ec234c25bdca8aa181ab.diff";

Since this only changes the version pin, we prefer using substituteInPlace or sed to reduce the change of apply conflicts

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinball: init at 0.3.20201218
Date: Mon, 08 Feb 2021 12:46:33 +0000
Message-ID: <111668.rc572019188@nixpkgs.nixlore.dev>
In-Reply-To: <111668.patch.52c623bc8cfb@nixpkgs.nixlore.dev>
References: <111668@nixpkgs.nixlore.dev> <111668.patch.52c623bc8cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111668#discussion_r572019188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26853,6 +26853,11 @@ in
>      boost = boost166;
>    };
>  
> +  pinball = callPackage ../games/pinball {
> +    autoreconfHook = with buildPackages;
> +      autoreconfHook.override { automake = automake115x; };

```suggestion
    autoreconfHook = autoreconfHook.override { automake = buildPackages.automake115x; };
```

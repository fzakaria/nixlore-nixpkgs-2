From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mplus-outline-fonts: add github release
Date: Sat, 26 Mar 2022 10:35:52 +0000
Message-ID: <151705.rc835749145@nixpkgs.nixlore.dev>
In-Reply-To: <151705.patch.8ceca9f36b9c@nixpkgs.nixlore.dev>
References: <151705@nixpkgs.nixlore.dev> <151705.patch.8ceca9f36b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151705#discussion_r835749145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24084,7 +24084,8 @@ with pkgs;
>  
>    mph_2b_damase = callPackage ../data/fonts/mph-2b-damase { };
>  
> -  mplus-outline-fonts = callPackage ../data/fonts/mplus-outline-fonts { };
> +  mplus-outline-fonts = recurseIntoAttrs
> +    (callPackage ../data/fonts/mplus-outline-fonts { });

```suggestion
  mplus-outline-fonts = recurseIntoAttrs (callPackage ../data/fonts/mplus-outline-fonts { });
```

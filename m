From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Mon, 17 Jan 2022 17:48:02 +0000
Message-ID: <155395.rc786211549@nixpkgs.nixlore.dev>
In-Reply-To: <155395.patch.4a403f9e3392@nixpkgs.nixlore.dev>
References: <155395@nixpkgs.nixlore.dev> <155395.patch.4a403f9e3392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155395#discussion_r786211549
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/planetaryannihilation/default.nix b/pkgs/games/planetaryannihilation/default.nix
> @@ -16,7 +16,8 @@ assert ((config.planetary_annihilation or null).sha256 or null) != null;
>  */
>  
>  stdenv.mkDerivation {
> -  name = "planetary-annihalation";
> +  pname = "planetary-annihalation";
> +  version = "62857";
>  
>    src = fetchurl {

We can use the following and drop the `config` stuff completely.


```
  src = requireFile {
    message = "This file has to be downloaded manually via nix-prefetch-url.";
    name = "PA_Linux_${version}.tar.bz2";
    sha256 = "0imi3k5144dsn3ka9khx3dj76klkw46ga7m6rddqjk4yslwabh3k";
  };
```

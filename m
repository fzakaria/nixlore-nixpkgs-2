From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluej: 5.0.3 -> 5.1.0
Date: Tue, 23 May 2023 13:33:39 +0000
Message-ID: <232391.rc1202343495@nixpkgs.nixlore.dev>
In-Reply-To: <232391.patch.cf69135539e3@nixpkgs.nixlore.dev>
References: <232391@nixpkgs.nixlore.dev> <232391.patch.cf69135539e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232391#discussion_r1202343495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/17.nix b/pkgs/development/compilers/openjdk/openjfx/17.nix
> @@ -14,6 +14,18 @@ let
>      java = openjdk17_headless;
>    });
>  
> +  dashed-icu-version = lib.concatStringsSep "-" (lib.splitString "." (lib.getVersion icu71));
> +  underscored-icu-version = lib.concatStringsSep "_" (lib.splitString "." (lib.getVersion icu71));
> +  icu-data = fetchurl {
> +      url = "https://github.com/unicode-org/icu/releases/download/release-${dashed-icu-version}/icu4c-${underscored-icu-version}-data-bin-l.zip";

```suggestion
    url = "https://github.com/unicode-org/icu/releases/download/release-${dashed-icu-version}/icu4c-${underscored-icu-version}-data-bin-l.zip";
```

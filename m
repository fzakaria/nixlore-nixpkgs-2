From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Guile: init at 3.0
Date: Wed, 29 Sep 2021 11:29:28 +0000
Message-ID: <139858.rc718414977@nixpkgs.nixlore.dev>
In-Reply-To: <139858.patch.af62264e5c3c@nixpkgs.nixlore.dev>
References: <139858@nixpkgs.nixlore.dev> <139858.patch.af62264e5c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139858#discussion_r718414977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/1.8.nix b/pkgs/development/interpreters/guile/1.8.nix
> @@ -1,32 +1,51 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "guile-1.8.8";
> +  pname = "guile";
> +  version = "1.8.8";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/guile/${name}.tar.gz";
> +    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";

```suggestion
    url = "mirror://gnu/guile/guile-${version}.tar.gz";
```
Not replacing every possible occurrence of pname is preferred. Otherwise it is harder than it needs to be to get the original URL.

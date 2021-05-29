From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: 5.6.0 -> 6.0.0.1
Date: Sat, 29 May 2021 01:12:18 +0000
Message-ID: <124223.rc641869152@nixpkgs.nixlore.dev>
In-Reply-To: <124223.r671700540@nixpkgs.nixlore.dev>
References: <124223@nixpkgs.nixlore.dev> <124223.r671700540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124223#discussion_r641869152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/benchmark/papi/5.7.nix b/pkgs/development/libraries/science/benchmark/papi/5.7.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  version = "5.7.0";
> +  pname = "papi";
> +
> +  src = fetchurl {
> +    url = "https://bitbucket.org/icl/papi/get/papi-5-7-0-t.tar.gz";

```suggestion
    url = "https://bitbucket.org/icl/papi/get/papi-${replaceStrings ["."] ["-"] version}-t.tar.gz";
```

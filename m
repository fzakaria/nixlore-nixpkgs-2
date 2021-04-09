From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.38.3 -> 0.39.0
Date: Fri, 09 Apr 2021 19:49:20 +0000
Message-ID: <115253.rc610870330@nixpkgs.nixlore.dev>
In-Reply-To: <115253.rc588910942@nixpkgs.nixlore.dev>
References: <115253@nixpkgs.nixlore.dev> <115253.rc588910942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115253#discussion_r610870330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -24,9 +24,9 @@ stdenv.mkDerivation (rec {
> [...]
>  
>    ponygbenchmark = fetchurl {
> -    url = "https://github.com/google/benchmark/archive/v1.5.0.tar.gz";
> -    sha256 = "06i2cr4rj126m1zfz0x1rbxv1mw1l7a11mzal5kqk56cdrdicsiw";
> -    name = "v1.5.0.tar.gz";
> +    url = "https://github.com/google/benchmark/archive/v1.5.2.tar.gz";
> +    sha256 = "033hgsc76bcii1gwd8hdc7z1iqdnggk4f8cq0hzh98dsjsvxmjyw";
> +    name = "v1.5.2.tar.gz";

```suggestion
    url = "https://github.com/google/benchmark/archive/v{ponygbenchmark_version}.tar.gz";
    sha256 = "033hgsc76bcii1gwd8hdc7z1iqdnggk4f8cq0hzh98dsjsvxmjyw";
    name = "v{ponygbenchmark_verison}.tar.gz";
```

and then define ponygbenchmark_version next to the version.

fetchFromGitHub is always required when fetching git repositories from GitHub because it can either use git or fetch a tarball which is flexible and speeds things up.

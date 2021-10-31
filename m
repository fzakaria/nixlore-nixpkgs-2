From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] abseil-cpp: remove cxx standard flag
Date: Sun, 31 Oct 2021 20:17:27 +0000
Message-ID: <143967.rc739870961@nixpkgs.nixlore.dev>
In-Reply-To: <143967.patch.76079c145bdc@nixpkgs.nixlore.dev>
References: <143967@nixpkgs.nixlore.dev> <143967.patch.76079c145bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143967#discussion_r739870961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31166,7 +31166,12 @@ with pkgs;
> [...]
>    or-tools = callPackage ../development/libraries/science/math/or-tools {
>      python = python3;
> -    abseil-cpp = abseil-cpp.override { static = true; };
> +    # or-tools builds with -std=c++17, so abseil-cpp must
> +    # also be built that way
> +    abseil-cpp = abseil-cpp.override {
> +      static = true;
> +      cxxStandard = 17;

```suggestion
      cxxStandard = "17";
```

From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix aarch64-darwin build
Date: Mon, 14 Nov 2022 07:59:33 +0000
Message-ID: <193589.rc1021173346@nixpkgs.nixlore.dev>
In-Reply-To: <193589.patch.e3a7c410a77f@nixpkgs.nixlore.dev>
References: <193589@nixpkgs.nixlore.dev> <193589.patch.e3a7c410a77f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193589#discussion_r1021173346
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -16,9 +17,17 @@ stdenv.mkDerivation rec {
> [...]
> +    hash = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";
>    };
>  
> +  patches = [
> +    # fix tests under --with-jemalloc-prefix=, see https://github.com/jemalloc/jemalloc/pull/2340
> +    (fetchpatch {
> +      url = "https://github.com/jemalloc/jemalloc/commit/d00ecee6a8dfa90afcb1bbc0858985c17bef6559.patch";
> +      hash = "sha256:11wp6byrhxi8ymqgknb40xx5xcwyj60ydajqh2029qc924ivi61p";

Please don't use `hash =`, some tools are not working with it yet.

Also the separator is dash, not colon.

```suggestion
      sha256 = "sha256-11wp6byrhxi8ymqgknb40xx5xcwyj60ydajqh2029qc924ivi61p";
```

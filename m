From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix aarch64-darwin build
Date: Fri, 30 Sep 2022 17:59:11 +0000
Message-ID: <193589.rc984829765@nixpkgs.nixlore.dev>
In-Reply-To: <193589.rc984762469@nixpkgs.nixlore.dev>
References: <193589@nixpkgs.nixlore.dev> <193589.rc984762469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193589#discussion_r984829765
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -19,6 +20,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";
>    };
>  
> +  patches = [
> +    # fix tests under --with-jemalloc-prefix=, see https://github.com/jemalloc/jemalloc/pull/2340
> +    (fetchpatch {
> +      url = "https://github.com/jemalloc/jemalloc/commit/d00ecee6a8dfa90afcb1bbc0858985c17bef6559.patch";
> +      sha256 = "sha256:11wp6byrhxi8ymqgknb40xx5xcwyj60ydajqh2029qc924ivi61p";

SRI looks simpler, though a little confused on raw hash vs sri hash, looks like both "sha256:" and "sha256-" are accepted by `fetchurl` and `fetchpatch`

https://nixos.wiki/wiki/Nix_Hash says "sha256:" is dangerous or something with no clear action.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix#L61 also used by `fetchpatch` says `hash` is an `SRI` hash
https://github.com/NixOS/nix/blob/646af7325d93f98802b989f8a8e008a25f7a4788/src/libutil/hash.cc#L154 but looks like `outputHash` can handle raw "sha256:" hashes too

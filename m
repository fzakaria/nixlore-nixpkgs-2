From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix aarch64-darwin build
Date: Fri, 30 Sep 2022 12:00:10 +0000
Message-ID: <193589.rc984516598@nixpkgs.nixlore.dev>
In-Reply-To: <193589.rc984416043@nixpkgs.nixlore.dev>
References: <193589@nixpkgs.nixlore.dev> <193589.rc984416043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193589#discussion_r984516598
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";
>    };
>  
> +  patches = [
> +    # fix tests under --with-jemalloc-prefix=, see https://github.com/jemalloc/jemalloc/pull/2340
> +    ./0001-tests-fnobuiltin.patch

My concern was that that commit isn't part of jemalloc history or even repo yet. But at least seems it can be fetched.
Would it always be there or may disappear after the pull request is closed?

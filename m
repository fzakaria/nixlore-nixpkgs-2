From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpdk: 21.11 -> 22.03
Date: Wed, 11 May 2022 12:34:24 +0000
Message-ID: <171648.rc870246331@nixpkgs.nixlore.dev>
In-Reply-To: <171648.rc868984525@nixpkgs.nixlore.dev>
References: <171648@nixpkgs.nixlore.dev> <171648.rc868984525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171648#discussion_r870246331
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spdk/default.nix b/pkgs/development/libraries/spdk/default.nix
> @@ -10,9 +10,19 @@
> [...]
>  , openssl
> +, fetchurl
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  # The old version has some CVEs howver they should not affect SPDK's usage of the framework: https://github.com/NixOS/nixpkgs/pull/171648#issuecomment-1121964568
> +  dpdk' = dpdk.overrideAttrs (old: rec {

Doesn't appear to be trivial (I've given it a try and run into two problems already), so as long as upstream dpdk works I'd say we should just use that.

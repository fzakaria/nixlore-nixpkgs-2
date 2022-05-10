From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpdk: 21.11 -> 22.03
Date: Tue, 10 May 2022 12:58:20 +0000
Message-ID: <171648.rc869204207@nixpkgs.nixlore.dev>
In-Reply-To: <171648.rc868984525@nixpkgs.nixlore.dev>
References: <171648@nixpkgs.nixlore.dev> <171648.rc868984525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171648#discussion_r869204207
X-GitHub-Login: ajs124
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

> One thing I might suggest though is using specifically spdk's dpdk fork rather than upstream dpdk?

That's what I meant

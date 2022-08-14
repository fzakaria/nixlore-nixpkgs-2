From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbluray: fix various java related issues
Date: Sun, 14 Aug 2022 00:52:34 +0000
Message-ID: <186474.rc945213199@nixpkgs.nixlore.dev>
In-Reply-To: <186474.rc945210738@nixpkgs.nixlore.dev>
References: <186474@nixpkgs.nixlore.dev> <186474.rc945210738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186474#discussion_r945213199
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbluray/default.nix b/pkgs/development/libraries/libbluray/default.nix
> @@ -20,7 +20,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-wksPQcW3N7u2XFRP5jSVY3p3HBClGd/IAudp8RK0O3U=";
>    };
>  
> -  patches = optional withJava ./BDJ-JARFILE-path.patch;
> +  patches = [
> +    (optional withJava ./BDJ-JARFILE-path.patch)
> +    (optional withJava ./libbluray-1.3.1-Fix-build-failure-after-Oracle-Java-CPU-for-April-2022.patch)

The BDJ patch was already optional, meanwhile the second patch do not break anything if the feature is not enabled, as that is only related to the compilation of the java feature.

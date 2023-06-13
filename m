From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jruby: 9.3.9.0 -> 9.4.3.0
Date: Tue, 13 Jun 2023 03:26:05 +0000
Message-ID: <237187.rc1227480730@nixpkgs.nixlore.dev>
In-Reply-To: <237187.rc1225922060@nixpkgs.nixlore.dev>
References: <237187@nixpkgs.nixlore.dev> <237187.rc1225922060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237187#discussion_r1227480730
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,27 +1,28 @@
> -{ lib, stdenv, callPackage, fetchurl, makeWrapper, jre }:
> +{ lib, stdenv, callPackage, fetchurl, makeBinaryWrapper, jre }:
>  
>  let
>  # The version number here is whatever is reported by the RUBY_VERSION string
> -rubyVersion = callPackage ../ruby/ruby-version.nix {} "2" "5" "7" "";
> +rubyVersion = callPackage ../ruby/ruby-version.nix {} "3" "1" "4" "";
>  jruby = stdenv.mkDerivation rec {

Thanks for reviewing. I refactored the expression to use the `finalAttrs` pattern.

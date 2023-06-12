From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jruby: 9.3.9.0 -> 9.4.3.0
Date: Mon, 12 Jun 2023 12:04:02 +0000
Message-ID: <237187.rc1226557322@nixpkgs.nixlore.dev>
In-Reply-To: <237187.rc1225922060@nixpkgs.nixlore.dev>
References: <237187@nixpkgs.nixlore.dev> <237187.rc1225922060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237187#discussion_r1226557322
X-GitHub-Login: drupol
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

Here, I recommend using the `finalAttrs` pattern. To learn more about it, I suggest referring to the following resources:

1. Historical Discussion: The discourse thread at https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293 provides insights into the benefits of avoiding recursive expressions in Nixpkgs.
2. Documentation: The Nixpkgs manual provides detailed information on `mkDerivation` and recursive attributes. You can find it at https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes.
3. Implementation Example: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe.

I hope these resources provide valuable insights and guidance for your needs. If you have any further questions, feel free to ask.

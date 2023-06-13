From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jruby: 9.3.9.0 -> 9.4.3.0
Date: Tue, 13 Jun 2023 03:30:13 +0000
Message-ID: <237187.rc1227482424@nixpkgs.nixlore.dev>
In-Reply-To: <237187.rc1227478741@nixpkgs.nixlore.dev>
References: <237187@nixpkgs.nixlore.dev> <237187.rc1227478741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237187#discussion_r1227482424
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -136,7 +136,7 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
>  
>    # As of ruby 3.0, ruby headers require -fdeclspec when building with clang
>    # Introduced in https://github.com/ruby/ruby/commit/0958e19ffb047781fe1506760c7cbd8d7fe74e57
> -  env.NIX_CFLAGS_COMPILE = toString (lib.optionals (stdenv.cc.isClang && lib.versionAtLeast ruby.version.major "3") [
> +  env.NIX_CFLAGS_COMPILE = toString (lib.optionals (ruby.rubyEngine == "ruby" && stdenv.cc.isClang && lib.versionAtLeast ruby.version.major "3") [

Yes, it's needed for `jruby.devEnv` to work. Otherwise it tries to evaluate `jruby.version.major` and fails.

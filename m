From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: only set CC when cross-compiling
Date: Tue, 23 Jun 2020 20:22:09 +0000
Message-ID: <91347.rc444484312@nixpkgs.nixlore.dev>
In-Reply-To: <91347.rc444452843@nixpkgs.nixlore.dev>
References: <91347@nixpkgs.nixlore.dev> <91347.rc444452843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91347#discussion_r444484312
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.13.nix b/pkgs/development/compilers/go/1.13.nix
> @@ -156,16 +156,18 @@ stdenv.mkDerivation rec {
> [...]
>      else
> -      null;
> +      if stdenv.isDarwin then "clang" else "gcc";
>    CXX_FOR_TARGET = if (stdenv.buildPlatform != stdenv.targetPlatform) then
>        "${pkgsTargetTarget.stdenv.cc}/bin/${pkgsTargetTarget.stdenv.cc.targetPrefix}c++"
>      else
> -      null;
> +      if stdenv.isDarwin then "clang++" else "g++";

Same as above but `c++`.

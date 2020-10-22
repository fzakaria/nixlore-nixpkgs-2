From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 13:14:17 +0000
Message-ID: <100660.rc510150807@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r512959737@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r512959737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510150807
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +
> +The first step will be to build the Maven project as a fixed-output derivation in order to collect the Maven repository -- below is an [example](https://github.com/fzakaria/nixos-maven-example/blob/main/double-invocation-repository.nix).
> +
> +> Traditionally the Maven repository is at _~/.m2/repository_. We will override this to be the $out directory.
> +
> +```nix
> +{ pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, maven ? pkgs.maven }:
> +with stdenv;

Never do that, especially in docs! https://nix.dev/anti-patterns/language.html#with-attrset-expression

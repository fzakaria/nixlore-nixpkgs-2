From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 13:28:58 +0000
Message-ID: <100660.rc510161539@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r512959737@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r512959737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510161539
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +> This instructs the JAR to look for the necessary dependencies in the _lib/_ relative folder. The layout of the folder is also in the _maven repository_ style.
> +
> +We will modify the derivation above to add a symlink to our repository so that it's accessible to our JAR during the _installPhase_.
> +
> +```nix
> +{ pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, lib ? pkgs.lib
> +, maven ? pkgs.maven, callPackage ? pkgs.callPackage
> +, makeWrapper ? pkgs.makeWrapper, jre ? pkgs.jre }:

If it'll be clearer when a nix expression is targeted at contributors or `shell.nix` writers, I should tell you when to remove these `?` defaults, since in many cases these are not recommended as `callPackage` takes care of these defaults.

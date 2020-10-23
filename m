From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Fri, 23 Oct 2020 07:49:08 +0000
Message-ID: <100660.rc510698567@nixpkgs.nixlore.dev>
In-Reply-To: <100660.r515356714@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.r515356714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510698567
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,360 @@
> [...]
> +If your package uses _SNAPSHOT_ dependencies or _version ranges_; there is a strong likelihood that over-time your output hash will change since the resolved dependencies may change. Hence this method is less recommended then using `buildMaven`.
> +
> +## Building a JAR
> +
> +Regardless of which strategy is chosen above, the step to build the derivation is the same.
> +
> +```nix
> +{ pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, lib ? pkgs.lib

It's confusing to see the defaults (`?`) in here, IMO. Because I think most readers will just want to use the methods presented here to contribute packages, and in that case that is bad practice.

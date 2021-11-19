From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Fri, 19 Nov 2021 17:56:22 +0000
Message-ID: <119444.rc753406609@nixpkgs.nixlore.dev>
In-Reply-To: <119444.patch.01f4c7ec881a@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev> <119444.patch.01f4c7ec881a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#discussion_r753406609
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenic-view/default.nix b/pkgs/development/tools/scenic-view/default.nix
> @@ -1,8 +1,5 @@
> -{ lib, stdenv, fetchFromGitHub, jdk, gradleGen, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper }:
> +{ lib, stdenv, fetchFromGitHub, jdk, gradle, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper }:
>  let
> -  # The default one still uses jdk8 (#89731)
> -  gradle = (gradleGen.override (old: { java = jdk; })).gradle_latest;

Deleting this override is okay, because `gradle` (which is the latest Gradle) currently uses `jdk17`, which is currently equal to `jdk`, by default.

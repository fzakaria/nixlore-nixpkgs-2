From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Fri, 19 Nov 2021 17:55:05 +0000
Message-ID: <119444.rc753405767@nixpkgs.nixlore.dev>
In-Reply-To: <119444.patch.01f4c7ec881a@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev> <119444.patch.01f4c7ec881a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#discussion_r753405767
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenebuilder/default.nix b/pkgs/development/tools/scenebuilder/default.nix
> @@ -1,6 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, jdk11, gradleGen, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper, glib, wrapGAppsHook }:
> +{ lib, stdenv, fetchFromGitHub, jdk11, gradle_6, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper, glib, wrapGAppsHook }:
>  let
> -  gradle = (gradleGen.override (old: { java = jdk11; })).gradle_6_9;
> +  gradle = gradle_6;

Deleting this override is okay, because `gradle_6` now uses `jdk11` by default.

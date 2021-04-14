From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Wed, 14 Apr 2021 19:11:20 +0000
Message-ID: <119444.rc613520148@nixpkgs.nixlore.dev>
In-Reply-To: <119444.patch.01f4c7ec881a@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev> <119444.patch.01f4c7ec881a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#discussion_r613520148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -1,17 +1,15 @@
> -{ lib, stdenv, fetchurl, unzip, jdk, java ? jdk, makeWrapper }:
> +{ lib, stdenv, fetchurl, unzip, jdk, jdk11, jdk8, makeWrapper }:
> +
> +rec {
> +  gradleGen = {version, nativeVersion, jdk, src, sha256 } : stdenv.mkDerivation {

```suggestion
  gradleGen = { version, nativeVersion, jdk, src, sha256 } : stdenv.mkDerivation {
```

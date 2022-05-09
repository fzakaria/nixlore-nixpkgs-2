From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Mon, 09 May 2022 15:10:55 +0000
Message-ID: <163279.rc868124608@nixpkgs.nixlore.dev>
In-Reply-To: <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev> <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#discussion_r868124608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub }:
> +{ lib, stdenv, fetchFromGitHub, cmake, buildXXHSum ? false, buildSharedLibs ? ! stdenv.hostPlatform.isStatic }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, cmake
, buildXXHSum ? false
, buildSharedLibs ? !stdenv.hostPlatform.isStatic
}:
```

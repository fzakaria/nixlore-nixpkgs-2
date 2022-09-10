From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cctz: fix build
Date: Sat, 10 Sep 2022 22:00:06 +0000
Message-ID: <180325.rc967707467@nixpkgs.nixlore.dev>
In-Reply-To: <180325.rc967522159@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev> <180325.rc967522159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325#discussion_r967707467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctz/default.nix b/pkgs/development/libraries/cctz/default.nix
> @@ -1,4 +1,6 @@
> -{ lib, stdenv, fetchFromGitHub, darwin }:
> +{ lib, stdenv, fetchFromGitHub, darwin
> +, enableStatic ? stdenv.targetPlatform.isStatic
> +}:

I edited your comment to directly use ``stdenv.targetPlatform.isStatic``

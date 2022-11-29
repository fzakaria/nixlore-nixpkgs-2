From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.trustme: Fix tests on aarch64
Date: Tue, 29 Nov 2022 14:06:01 +0000
Message-ID: <203584.rc1034797059@nixpkgs.nixlore.dev>
In-Reply-To: <203584.patch.42740da241e6@nixpkgs.nixlore.dev>
References: <203584@nixpkgs.nixlore.dev> <203584.patch.42740da241e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203584#discussion_r1034797059
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trustme/default.nix b/pkgs/development/python-modules/trustme/default.nix
> @@ -23,7 +23,7 @@ buildPythonPackage rec {
>    checkInputs = [
>      service-identity
>      pytestCheckHook
> -  ] ++ lib.optionals (!stdenv.isDarwin && !stdenv.isAarch64) [
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

This is meant to be not aarch64-darwin. Switch the && to an ||. My apologies; I didn't clock the change in the review of my PR.

(Because as we all know, !(A && B) is !A || !B, and yet we still make this slip)
```suggestion
  ] ++ lib.optionals (!stdenv.isDarwin || !stdenv.isAarch64) [
```

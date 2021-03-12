From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spike: fix build and tests.
Date: Fri, 12 Mar 2021 00:35:41 +0000
Message-ID: <116010.rc592828592@nixpkgs.nixlore.dev>
In-Reply-To: <116010.patch.ab42a2b2d27f@nixpkgs.nixlore.dev>
References: <116010@nixpkgs.nixlore.dev> <116010.patch.ab42a2b2d27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116010#discussion_r592828592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/riscv-pk/default.nix b/pkgs/misc/riscv-pk/default.nix
> @@ -1,15 +1,13 @@
> [...]
> -  rev = "e5846a2bc707eaa58dc8ab6a8d20a090c6ee8570";
> -  sha256 = "1clynpp70fnbgsjgxx7xi0vrdrj1v0h8zpv0x26i324kp2gwylf4";
> -  revCount = "438";
> -  shortRev = "e5846a2";
> -in stdenv.mkDerivation {
> -  name = "riscv-pk-0.1pre${revCount}_${shortRev}";
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, payload ? null }:
> +stdenv.mkDerivation rec {

```suggestion
{ lib, stdenv, fetchFromGitHub, autoreconfHook, payload ? null }:

stdenv.mkDerivation rec {
```

small nit

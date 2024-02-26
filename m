From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Mon, 26 Feb 2024 21:10:38 +0000
Message-ID: <209794.rc1503303647@nixpkgs.nixlore.dev>
In-Reply-To: <209794.patch.c304abf7cf0e@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev> <209794.patch.c304abf7cf0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#discussion_r1503303647
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbar/package.nix b/pkgs/by-name/xb/xbar/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenvNoCC, fetchurl, undmg, ... }:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "xbar";
> +  version = "2.1.7-beta";
> +  src = fetchurl {

```suggestion
  version = "2.1.7-beta";
  
  src = fetchFromGitHub {
```
just some formatting, and if you go the way of building from source (which you should) then you can switch to the fetchFromGitHub wrapper

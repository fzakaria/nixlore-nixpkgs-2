From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Mon, 05 Sep 2022 13:08:18 +0000
Message-ID: <189807.rc962890995@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r962890995
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,55 @@
> +{ pkgs, lib, stdenv, fetchFromGitHub, fetchurl, substituteAll, iputils }:
> +let
> +  deps = import ./composition.nix { inherit pkgs; };
> +
> +  dist = stdenv.mkDerivation rec {

Add this as a passthru into the main derivation, use `mkDerivation (finalAttrs: { ... })` rather than `rec` so we can override `dist`

```
passthru.ui = dist;
```

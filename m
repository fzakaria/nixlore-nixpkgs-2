From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Sun, 05 Mar 2023 21:14:45 +0000
Message-ID: <206477.rc1125735492@nixpkgs.nixlore.dev>
In-Reply-To: <206477.patch.9f264f69f85e@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev> <206477.patch.9f264f69f85e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#discussion_r1125735492
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
> @@ -1,10 +1,43 @@
> -{ lib, makeSetupHook, nodejs, srcOnly, buildPackages, makeWrapper }:
> +{ lib, stdenvNoCC, makeSetupHook, nodejs, srcOnly, buildPackages, makeWrapper }:
>  
> +let
> +  patchedNode = stdenvNoCC.mkDerivation {

Can you add comments to explain why such a patched Node.js is necessary for the setup hook? Thanks!

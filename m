From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flood: repackage using buildNpmPackage; flood: 4.7.0 -> unstable-2023-06-03
Date: Wed, 26 Jul 2023 21:31:52 +0000
Message-ID: <245435.rc1275502959@nixpkgs.nixlore.dev>
In-Reply-To: <245435.rc1275179163@nixpkgs.nixlore.dev>
References: <245435@nixpkgs.nixlore.dev> <245435.rc1275179163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245435#discussion_r1275502959
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/flood/default.nix b/pkgs/applications/networking/p2p/flood/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildNpmPackage, fetchFromGitHub }:
> +
> +buildNpmPackage rec {
> +  pname = "flood";
> +  version = "4.7.0";

I tried to backport this commit but it fails to apply cleanly in the current version. We can probably backport more patches to make this work, but it seems that it is better to just override this locally if you need to work with modern qBittorrent versions for now.

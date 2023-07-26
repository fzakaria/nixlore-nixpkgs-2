From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flood: repackage using buildNpmPackage; flood: 4.7.0 -> unstable-2023-06-03
Date: Wed, 26 Jul 2023 15:53:28 +0000
Message-ID: <245435.rc1275179163@nixpkgs.nixlore.dev>
In-Reply-To: <245435.patch.207166a65d5a@nixpkgs.nixlore.dev>
References: <245435@nixpkgs.nixlore.dev> <245435.patch.207166a65d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245435#discussion_r1275179163
X-GitHub-Login: winterqt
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

Can we add https://github.com/jesec/flood/commit/6ff622c6b98fc896fcbd0657691e2a4a3b746d3b as a patch? It fixes using Flood with modern qBittorrent versions, which has been broken for quite a while due to qBittorrent's horrible API breaking policy.

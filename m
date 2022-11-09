From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: 6.26.06 -> 6.26.08
Date: Wed, 09 Nov 2022 18:16:56 +0000
Message-ID: <200412.rc1018271927@nixpkgs.nixlore.dev>
In-Reply-To: <200412.patch.d474e39f7d57@nixpkgs.nixlore.dev>
References: <200412@nixpkgs.nixlore.dev> <200412.patch.d474e39f7d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200412#discussion_r1018271927
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -57,11 +57,13 @@ in
> [...]
>    pname = "root";
> -  version = "6.26.06";
> +  version = "6.26.08";
>  
> -  src = fetchurl {
> -    url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
> -    hash = "sha256-sfc8l2pYClxWyMigFSWCod/FYLTdgOG3VFI3tl5sics=";
> +  src = fetchFromGitHub {

Ant specific reason to use `fetchFromGitHub`(`fetchzip`)? Nice thing about `fetchurl` is that it mirrors to `tarballs.nixos.org`.

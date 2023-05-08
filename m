From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.5.0?=
Date: Mon, 08 May 2023 18:59:18 +0000
Message-ID: <225735.rc1187786532@nixpkgs.nixlore.dev>
In-Reply-To: <225735.patch.d0329be29789@nixpkgs.nixlore.dev>
References: <225735@nixpkgs.nixlore.dev> <225735.patch.d0329be29789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225735#discussion_r1187786532
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -22,19 +20,32 @@ ocamlPackages.buildDunePackage {
> [...]
>      digestif
> +    dune-site
>      ezjsonm
>      fileutils
>      fmt
>      jingoo
> -    lambdasoup
> +    (lambdasoup.overrideAttrs (old: rec {

This local override is not needed, see: #230755.

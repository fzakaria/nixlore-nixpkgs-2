From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Sat, 25 Mar 2023 13:28:37 +0000
Message-ID: <206763.rc1148369545@nixpkgs.nixlore.dev>
In-Reply-To: <206763.patch.671f7556b236@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev> <206763.patch.671f7556b236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#discussion_r1148369545
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -28,9 +28,14 @@ let
> [...]
> +
> +  tlpdbVersion = tlpdb."00texlive.config";
> +
>    # the set of TeX Live packages, collections, and schemes; using upstream naming
> -  tl = let
> -    orig = import ./tlpdb.nix;
> +  tl = assert lib.assertMsg (tlpdbVersion.year == version.texliveYear) "TeX Live year in tlpdb.nix and texlive do not match, refusing to evaluate";
> +    assert lib.assertMsg (tlpdbVersion.frozen == version.final) "TeX Live final status in tlpdb.nix and texlive do not match, refusing to evaluate"; let

Nix is lazy, but frustratingly not lazy enough: this assert makes it impossible to evaluate `texlive.tlpdb-nix`, even though it is independent of `tl`. Is there a better place for this assert?

From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_haskellPackages.Agda:_Fix_build_for_ghc_8.10.2_?= =?utf-8?q?=E2=86=92_8.10.3_upgrade?=
Date: Mon, 28 Dec 2020 00:32:06 +0000
Message-ID: <107695.rc549181265@nixpkgs.nixlore.dev>
In-Reply-To: <107695.rc549073624@nixpkgs.nixlore.dev>
References: <107695@nixpkgs.nixlore.dev> <107695.rc549073624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107695#discussion_r549181265
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
> @@ -98,4 +98,10 @@ self: super: {
> [...]
>    # Break out of "Cabal < 3.2" constraint.
>    stylish-haskell = doJailbreak super.stylish-haskell;
> +
> +  # Agda 2.6.1.2 only declares a transformers dependency for ghc < 8.10.3.
> +  Agda = appendPatch super.Agda (pkgs.fetchpatch {
> +    url = "https://github.com/agda/agda/commit/76278c23d447b49f59fac581ca4ac605792aabbc.patch";
> +    sha256 = "1g34g8a09j73h89pk4cdmri0nb0qg664hkff45amcr9kyz14a9f3";
> +  });

Ah, thanks unfortunate.  I was able to confirm that as well with one of my own packages.

Well thanks for going back and forth with me on this.  I'll merge this in.

I imagine this will break the next time a new version for `Agda` is released, so please be on the lookout for that (and feel free to ping me again when you need this patch removed).

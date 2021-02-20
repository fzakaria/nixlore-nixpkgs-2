From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make derivation fix error message on missing pname or version
Date: Sat, 20 Feb 2021 19:17:50 +0000
Message-ID: <113774.rc579696999@nixpkgs.nixlore.dev>
In-Reply-To: <113774.patch.e68c885aee69@nixpkgs.nixlore.dev>
References: <113774@nixpkgs.nixlore.dev> <113774.patch.e68c885aee69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113774#discussion_r579696999
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -91,6 +91,7 @@ in rec {
>  
>      , ... } @ attrs:
>  
> +      assert !lib.hasAttr "name" attrs -> lib.assertMsg (lib.hasAttrs [ "pname" "version" ] attrs ) "Derivation needs a pname and a version";

There are like a gazillion derivations in nixpkgs that do not use `pname` and `version`, many of them because they call `mkDerivation` through some wrapper.  This will never work and nixpkgs will just cease to evaluate altogether.  Sorry, but that's a :-1: from me.

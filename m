From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make derivation fix error message on missing pname or version
Date: Sat, 20 Feb 2021 23:08:11 +0000
Message-ID: <113774.rc579721290@nixpkgs.nixlore.dev>
In-Reply-To: <113774.rc579696999@nixpkgs.nixlore.dev>
References: <113774@nixpkgs.nixlore.dev> <113774.rc579696999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113774#discussion_r579721290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -91,6 +91,7 @@ in rec {
>  
>      , ... } @ attrs:
>  
> +      assert !lib.hasAttr "name" attrs -> lib.assertMsg (lib.hasAttrs [ "pname" "version" ] attrs ) "Derivation needs a pname and a version";

Then they need a fix or should use name. This won't get merged as long as it has eval errors so there is no chance it will break eval and no reason to thumb it down.

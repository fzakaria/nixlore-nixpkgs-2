From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make derivation fix error message on missing pname or version
Date: Sat, 20 Feb 2021 19:27:40 +0000
Message-ID: <113774.rc579698162@nixpkgs.nixlore.dev>
In-Reply-To: <113774.rc579696999@nixpkgs.nixlore.dev>
References: <113774@nixpkgs.nixlore.dev> <113774.rc579696999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113774#discussion_r579698162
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

What should work on the other hand is amending this logic to assert when one of `pname` and `version` is unset.

https://github.com/NixOS/nixpkgs/blob/2210eb352bca997658dd3d7221ec6f3f7b8db457/pkgs/stdenv/generic/make-derivation.nix#L191-L192

From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make derivation fix error message on missing pname or version
Date: Sat, 20 Feb 2021 19:27:22 +0000
Message-ID: <113774.rc579698106@nixpkgs.nixlore.dev>
In-Reply-To: <113774.rc579677350@nixpkgs.nixlore.dev>
References: <113774@nixpkgs.nixlore.dev> <113774.rc579677350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113774#discussion_r579698106
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -91,6 +91,7 @@ in rec {
>  
>      , ... } @ attrs:
>  
> +      assert !lib.hasAttr "name" attrs -> lib.assertMsg (lib.hasAttrs [ "pname" "version" ] attrs ) "Derivation needs a pname and a version";

I've made a quick test with this 
```nix
{ pkgs, ... }:
{
  doas-no-pam = pkgs.doas.override { withPAM = false; };
  pgpdump-no-compressed-packets = pkgs.pgpdump.override { supportCompressedPackets = false; };
  stoken-no-gtk3 = pkgs.stoken.override { withGTK3 = false; };
  tpm2-tools-no-abrmd = pkgs.tpm2-tools.override { abrmdSupport = false; };
}
```

And it seems to work fine.
(all these derivations use stdenv.mkDerivation)

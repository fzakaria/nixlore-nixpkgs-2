From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 1.7.3 -> 2.0.2
Date: Thu, 08 Sep 2022 18:38:14 +0000
Message-ID: <190144.rc966303196@nixpkgs.nixlore.dev>
In-Reply-To: <190144.patch.6cabaded4ac0@nixpkgs.nixlore.dev>
References: <190144@nixpkgs.nixlore.dev> <190144.patch.6cabaded4ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190144#discussion_r966303196
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
> @@ -1,54 +1,68 @@
> [...]
> +{ haskell
> +, haskellPackages
>  }:
> -mkDerivation rec {
> -  pname = "echidna";
> -  version = "1.7.3";
> +let
> +  hevm = haskell.lib.unmarkBroken (

Shouldn't this be fixed in the `hevm` derivation instead? Might as well have it work in other derivations too.

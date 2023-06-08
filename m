From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.hledger*: refactors
Date: Thu, 08 Jun 2023 17:52:24 +0000
Message-ID: <236682.rc1223375717@nixpkgs.nixlore.dev>
In-Reply-To: <236682.patch.0516ae1c43ff@nixpkgs.nixlore.dev>
References: <236682@nixpkgs.nixlore.dev> <236682.patch.0516ae1c43ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236682#discussion_r1223375717
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1047,52 +1047,45 @@ self: super: {
> [...]
> -      done
> -      mkdir -p $out/share/info
> -      cp -v embeddedfiles/*.info* $out/share/info/
> -    '';
> -  }) super.hledger;
> +  inherit (
> +    let
> +      # Copy hledger man pages from the source traball into the proper place.

traball => tarball

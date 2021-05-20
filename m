From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] Haskell updates
Date: Thu, 20 May 2021 08:19:37 +0000
Message-ID: <123682.rc635880122@nixpkgs.nixlore.dev>
In-Reply-To: <123682.rc635859612@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev> <123682.rc635859612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682#discussion_r635880122
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -259,8 +259,18 @@ self: super: builtins.intersectAttrs super {
>      '';
>    }));
>  
> -  # Patch to consider NIX_GHC just like xmonad does
> -  dyre = appendPatch super.dyre ./patches/dyre-nix.patch;
> +  dyre =
> +    appendPatch
> +      # dyre's tests appear to be trying to directly call GHC.

I didn't really try to debug this, but if you wanted to try to figure this out, please feel free!

From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Fri, 05 Feb 2021 09:00:52 +0000
Message-ID: <111985.rc570815793@nixpkgs.nixlore.dev>
In-Reply-To: <111985.patch.11621c887292@nixpkgs.nixlore.dev>
References: <111985@nixpkgs.nixlore.dev> <111985.patch.11621c887292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111985#discussion_r570815793
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1490,6 +1490,11 @@ self: super: {
>    gi-gtk-hs = assert super.gi-gtk-hs.version == "0.3.8.1"; self.gi-gtk-hs_0_3_9;
>    gi-xlib = assert super.gi-xlib.version == "2.0.8"; self.gi-xlib_2_0_9;
>  
> +  # Readline uses Distribution.Simple from Cabal 2, in a way that is not
> +  # compatible with Cabal 3
> +  readline = unmarkBroken (

If you're removed `broken = true` from `hackage-packages.nix`, you shouldn't need this `unmarkBroken` here.

Although you may want to remove `readline` from the list of broken packages in `configuration-hackage2nix.yaml`.

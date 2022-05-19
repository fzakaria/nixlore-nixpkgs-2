From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xmonad: adjust to reflect v0.17.0 update of xmonad
Date: Thu, 19 May 2022 15:28:33 +0000
Message-ID: <173623.rc877212642@nixpkgs.nixlore.dev>
In-Reply-To: <173623.rc877185424@nixpkgs.nixlore.dev>
References: <173623@nixpkgs.nixlore.dev> <173623.rc877185424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173623#discussion_r877212642
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
> @@ -128,33 +128,34 @@ in {
>              [ ( (mod4Mask,xK_r), compileRestart True)
>              , ( (mod4Mask,xK_q), restart "xmonad" True ) ]
> 
> +          compileRestart resume =
> +            dirs <- io getDirectories

I think `getDirectories` is of type `IO Directories` [here](https://hackage.haskell.org/package/xmonad-0.17.0/docs/XMonad-Core.html#v:getDirectories)?
This is where the directories are determined, you are probably mixing this up with the code that extracts them from `xmonad` internal state.

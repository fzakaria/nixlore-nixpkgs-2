From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] XMonad: configured recompile
Date: Sun, 27 Dec 2020 15:14:51 +0000
Message-ID: <107696.rc549124698@nixpkgs.nixlore.dev>
In-Reply-To: <107696.rc549118963@nixpkgs.nixlore.dev>
References: <107696@nixpkgs.nixlore.dev> <107696.rc549118963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107696#discussion_r549124698
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
> @@ -108,7 +120,7 @@ in {
>                { modMask = mod4Mask -- Use Super instead of Alt
>                , terminal = "urxvt" }
>                `additionalKeys`
> -              [ ( (mod4Mask,xK_r), compileRestart )
> +              [ ( (mod4Mask,xK_r), writeStateToFile >> compileRestart )

@xaverdh I took your suggestion and added a Bool `resume` parameter similar to the one used by `restart`. [88eee47](https://github.com/NixOS/nixpkgs/pull/107696/commits/88eee47d5d55a5ad6152e0e38a094b3b7910a378)

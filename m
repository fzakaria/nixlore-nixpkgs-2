From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] XMonad: configured recompile
Date: Sun, 27 Dec 2020 14:30:16 +0000
Message-ID: <107696.rc549120013@nixpkgs.nixlore.dev>
In-Reply-To: <107696.rc549118963@nixpkgs.nixlore.dev>
References: <107696@nixpkgs.nixlore.dev> <107696.rc549118963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107696#discussion_r549120013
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

I created bindings for `compileRestart` both with and without `writeStateToFile` since I occasionally (though very rarely) want to clear out the state (when I've made a mess of things while experimenting with my xmonad config).

Maybe it should accept a Bool parameter like `restart` does.

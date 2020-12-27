From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] XMonad: configured recompile
Date: Sun, 27 Dec 2020 14:32:57 +0000
Message-ID: <107696.rc549120235@nixpkgs.nixlore.dev>
In-Reply-To: <107696.rc549118963@nixpkgs.nixlore.dev>
References: <107696@nixpkgs.nixlore.dev> <107696.rc549118963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107696#discussion_r549120235
X-GitHub-Login: xaverdh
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

I was thinking of something like:
```haskell
compileRestart :: X ()
compileRestart = whenX (recompile True)
  $ writeStateToFile *> catchIO ( do
     dir  <- getXMonadDataDir
     args <- getArgs
     executeFile (dir </> compiledConfig) False args Nothing )
```

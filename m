From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimUtils.buildVimPlugin: prevent building two times
Date: Mon, 03 Oct 2022 07:59:22 +0000
Message-ID: <192733.c1265072943@nixpkgs.nixlore.dev>
In-Reply-To: <192733@nixpkgs.nixlore.dev>
References: <192733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192733#issuecomment-1265072943
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I preferred #193529 since I dont think anyone is using rtp (the warning being just in case) ? 

I don't have a strong preference, but you said under the other PR to add a warning instead. And I understood that as
``` nix
  rtp = lib.warn "`rtp` attribute is deprecated, use `outPath` instead." drv.outPath;
````
which still requires changing the way `rtp` attribute is added back to the way before https://github.com/NixOS/nixpkgs/commit/0dbca90d4129b6c4296b66899fd2750584b24c4f. But now I think that maybe you wanted to throw an error with 
```nix
rtp = throw "`rtp` attribute is deprecated, use `outPath` instead.";
```
which would be correct to do with an `overrideAttrs`.

> I dont remember what but I remember the `overrideAttrs = f: addRtp (drv.overrideAttrs f);` causing some problems, which is why I would like to avoid putting it back.

Looking back into https://github.com/NixOS/nixpkgs/pull/171064, the problems that you encountered could be that check hooks like `vimCommandCheckHook` were running multiple times
``` nix
...
rxrzl3ibgsh2z37jiww3wm8-vimplugin-zoxide.vim-2022-05-07...
vimplugin-zoxide.vim> vimCommandCheckHook
vimplugin-zoxide.vim> Executing vimCommandCheckHook
vimplugin-zoxide.vim> vimCommandCheckHook
vimplugin-zoxide.vim> Executing vimCommandCheckHook
```
this is because `addRtp` function removed with https://github.com/NixOS/nixpkgs/commit/0dbca90d4129b6c4296b66899fd2750584b24c4f was defined like this:
```nix
  addRtp = path: attrs: derivation:
    derivation // { rtp = "${derivation}"; } // {
      overrideAttrs = f: buildVimPlugin (attrs // f attrs);
    };
```
It was not only adding a `rtp` attribute but calling back `buildVimPlugin` which changes many other 
attributes of the derivation. One such attribute is `nativeBuildInputs`:
```nix
      nativeBuildInputs = attrs.nativeBuildInputs or []
      ++ [ vimCommandCheckHook neovimRequireCheckHook ]
      ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) vimGenDocHook;
```
As you can see, check hooks are added a second time.

Since I don't think the old definition was correct, I redefined it as
```nix
  addRtp = drv:
    drv // {
      rtp = lib.warn "`rtp` attribute is deprecated, use `outPath` instead." drv.outPath;
      overrideAttrs = f: addRtp (drv.overrideAttrs f);
    };
```
which still make sure that `rtp` attribute is kept after an `overrideAttrs` but only that. It doesn't affect any other attribute like `nativeBuildInputs`.

> a simple:

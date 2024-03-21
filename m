From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 21 Mar 2024 13:42:57 +0000
Message-ID: <234651.c2012342972@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2012342972
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by #293498, we should encourage new build helpers to pass all the arguments into the base build helper whenever possible, to avoid the need of new custom overriders. We don't want even more `override*Attrs`.

Should we encourage implementing new build helper with `fpArgs: (stdenv.mkDerivation fpArgs).overrideAttrs` , and fall back to  `lib.extendMkDerivation` when converting existing.build helpers with arguments not passable to the base build helper? Or should we define `lib.extendMkDerivation` this way and rename current implementation to `lib.adaptMkDerivation`?

Benefits of defining it as helper functions include function argument mirroring to the `overrideAttrs`-based approach to make it easy to see build helper arguments from `nix repl`.  The implementation would be like this:

```nix
{ lib }:
rec {
  extendMkDerivation = mkDerivationBase: attrsOverlay:
    lib.mirrorFunctionArgs
      (attrsOverlay { })
      (fpArgs: (mkDerivationBase fpArgs).overrideAttrs attrsOverlay);

  extendMkDerivationModified = modify: mkDerivationBase: attrsOverlay:
    fpArgs: modify (extendMkDerivation mkDerivationBase attrsOverlay fpArgs);

  adaptMkDerivation = mkDerivationBase: adapt:
    lib.mirrorFunctionArgs:
      (adapt { })
      (fpArgs: mkDerivationBase (finalAttrs: adapt finalAttrs (lib.toFunction fpArgs finalAttrs)));

  adaptMkDerivationModified = modify: mkDerivationBase: adapt:
    fpArgs: modify (adaptMkDerivation mkDerivationBase adapt fpArgs);
}
```

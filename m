From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/lib: make postFixup more resilient
Date: Thu, 25 Nov 2021 08:33:29 +0000
Message-ID: <147304.rc756669501@nixpkgs.nixlore.dev>
In-Reply-To: <147304.patch.556e22b30c87@nixpkgs.nixlore.dev>
References: <147304@nixpkgs.nixlore.dev> <147304.patch.556e22b30c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147304#discussion_r756669501
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
> @@ -285,7 +285,9 @@ rec {
>      enableLibraryProfiling = false;
>      isLibrary = false;
>      doHaddock = false;
> -    postFixup = "rm -rf $out/lib $out/nix-support $out/share/doc";
> +    postFixup = drv.postFixup or "" + ''
> +      rm -rf $out/lib $out/nix-support $out/share/doc
> +    '';

This ensures it doesn't break even if previous `postFixup` isn't ending in a newline.

```suggestion
    postFixup = ''
      rm -rf $out/lib $out/nix-support $out/share/doc
    '' + drv.postFixup or "";
```

From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/lib: make postFixup more resilient
Date: Thu, 25 Nov 2021 20:26:27 +0000
Message-ID: <147304.rc757115592@nixpkgs.nixlore.dev>
In-Reply-To: <147304.rc756669501@nixpkgs.nixlore.dev>
References: <147304@nixpkgs.nixlore.dev> <147304.rc756669501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147304#discussion_r757115592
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

I think this wouldn't work because the bash parser only parses a hash as the start of a comment if there's a space-like thing before.

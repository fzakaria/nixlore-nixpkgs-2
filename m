From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] ghc: Backport compact unwind support
Date: Fri, 01 Apr 2022 11:40:42 +0000
Message-ID: <166571.rc840503095@nixpkgs.nixlore.dev>
In-Reply-To: <166571.patch.517cb71b026b@nixpkgs.nixlore.dev>
References: <166571@nixpkgs.nixlore.dev> <166571.patch.517cb71b026b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166571#discussion_r840503095
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
> @@ -282,13 +282,14 @@ self: super: ({
> [...]
> +
>  } // lib.optionalAttrs pkgs.stdenv.isAarch64 {  # aarch64-darwin
>  
>    # https://github.com/fpco/unliftio/issues/87
>    unliftio = dontCheck super.unliftio;
>  
> -  # https://github.com/fpco/inline-c/issues/127
> -  inline-c-cpp = dontCheck super.inline-c-cpp;

Can you add this override back in `configuration-ghc-8.10.x.nix` and `configuration-8.8.x.nix`? The package would keep working there then.

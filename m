From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghcHEAD.inline-c-cpp: drop obsolete override
Date: Tue, 08 Aug 2023 10:01:43 +0000
Message-ID: <247824.rc1286897574@nixpkgs.nixlore.dev>
In-Reply-To: <247824.rc1286886429@nixpkgs.nixlore.dev>
References: <247824@nixpkgs.nixlore.dev> <247824.rc1286886429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247824#discussion_r1286897574
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
> @@ -102,11 +102,6 @@ self: super: {
>    # https://github.com/protolude/protolude/issues/127#issuecomment-1428807874
>    protolude = doJailbreak super.protolude;
>  
> -  # https://github.com/fpco/inline-c/pull/131
> -  inline-c-cpp =
> -    (if isDarwin then appendConfigureFlags ["--ghc-option=-fcompact-unwind"] else x: x)
> -    super.inline-c-cpp;

It's applied unconditionally in `configuration-darwin.nix` and I think all versions need it? (Well, GHC >= 9.4 is broken for unrelated reasons.)

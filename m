From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris2: Split builtin packages into outputs
Date: Tue, 11 Jan 2022 20:57:41 +0000
Message-ID: <154649.rc782519776@nixpkgs.nixlore.dev>
In-Reply-To: <154649.patch.3ca9ce2814f3@nixpkgs.nixlore.dev>
References: <154649@nixpkgs.nixlore.dev> <154649.patch.3ca9ce2814f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154649#discussion_r782519776
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris2-modules/idris2-compiler.nix b/pkgs/development/idris2-modules/idris2-compiler.nix
> @@ -51,6 +53,8 @@ in stdenv.mkDerivation rec {
>    checkInputs = [ gambit nodejs ]; # racket ];
>    checkFlags = [ "INTERACTIVE=" ];
>  
> +  outputs = [ "out" ] ++ vendored-packages;
> +
>    # TODO: Move this into its own derivation, such that this can be changed
>    #       without having to recompile idris2 every time.
>    postInstall = let

Should we add `prelude` (and maybe others?) to the global libraries? Or maybe don't take them out of $out in the first place? Without prelude, the interpreter won't even start.

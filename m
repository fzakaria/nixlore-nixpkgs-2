From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Mon, 05 Jul 2021 22:02:19 +0000
Message-ID: <129289.rc664139134@nixpkgs.nixlore.dev>
In-Reply-To: <129289.rc664127023@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev> <129289.rc664127023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#discussion_r664139134
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -361,7 +365,11 @@ stdenv.mkDerivation rec {
>      homepage = "http://haskell.org/ghc";
>      description = "The Glasgow Haskell Compiler";
>      license = lib.licenses.bsd3;
> -    platforms = ["x86_64-linux" "armv7l-linux" "aarch64-linux" "i686-linux" "x86_64-darwin"];
> +    # HACK: since we can't encode the libc / abi in platforms, we need
> +    # to make the platform list dependent on the evaluation platform
> +    # in order to avoid eval errors with musl which supports less
> +    # platforms than the default libcs (i. e. glibc / libSystem)

Sure, I'm happy to make the comment as good as possible -- but you understand the Hydra parts much better than me. If you could make a Github suggestion of how to word it, I'll apply it.

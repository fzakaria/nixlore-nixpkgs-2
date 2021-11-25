From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_13.libcxx: fix darwin build
Date: Thu, 25 Nov 2021 17:12:34 +0000
Message-ID: <147289.rc757050712@nixpkgs.nixlore.dev>
In-Reply-To: <147289.patch.7994b1dfc0a5@nixpkgs.nixlore.dev>
References: <147289@nixpkgs.nixlore.dev> <147289.patch.7994b1dfc0a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147289#discussion_r757050712
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/default.nix b/pkgs/development/compilers/llvm/13/default.nix
> @@ -247,11 +247,18 @@ let
> [...]
> +    libcxxabi = let
> +      stdenv_ = if stdenv.hostPlatform.useLLVM or false
>                 then overrideCC stdenv buildLlvmTools.clangNoLibcxx
>                 else stdenv;
> +      cxx-headers = callPackage ./libcxx {
> +        inherit llvm_meta;
> +        stdenv = stdenv_;
> +        isCxxHeaders = true;

I've seen `headersOnly` as the argument for triggering a headers only build  a couple times, might be nice to align with that convention?

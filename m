From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Tue, 08 Dec 2020 04:07:33 +0000
Message-ID: <105026.rc538018988@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r538018988
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -165,31 +195,59 @@ let
> [...]
> -    compiler-rt = callPackage ./compiler-rt.nix ({} //
> -      (stdenv.lib.optionalAttrs (stdenv.hostPlatform.useLLVM or false) {
> -        stdenv = overrideCC stdenv buildLlvmTools.lldClangNoCompilerRt;
> +    compiler-rt = let
> +      stdenv_ =
> +        if stdenv.hostPlatform.isDarwin && (stdenv.hostPlatform != stdenv.buildPlatform)
> +          then overrideCC stdenv buildLlvmTools.cctoolsClangNoCompilerRt
> +        else if stdenv.hostPlatform.useLLVM or false

the useLLVM flag should probably get precedence

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Tue, 30 Mar 2021 15:32:41 +0000
Message-ID: <117591.rc604208080@nixpkgs.nixlore.dev>
In-Reply-To: <117591@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r604208080
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/9/default.nix b/pkgs/development/compilers/llvm/9/default.nix
> @@ -125,7 +125,10 @@ let
>          echo "-rtlib=compiler-rt" >> $out/nix-support/cc-cflags
>          echo "-B${targetLlvmLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
>          echo "-nostdlib++" >> $out/nix-support/cc-cflags
> -      '' + mkExtraBuildCommands cc;
> +      '' + mkExtraBuildCommands cc
> +         + lib.optionalString stdenv.targetPlatform.isAndroid ''
> +           echo "-L${bintools.libc}/lib --no-dependent-libraries" >> $out/nix-support/cc-ldflags
> +      '';

I don't think you need this anymore?

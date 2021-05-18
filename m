From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_11.compiler-rt: fix build on x86_64-darwin
Date: Tue, 18 May 2021 15:09:08 +0000
Message-ID: <123524.rc634477233@nixpkgs.nixlore.dev>
In-Reply-To: <123524.patch.2794edad9ff4@nixpkgs.nixlore.dev>
References: <123524@nixpkgs.nixlore.dev> <123524.patch.2794edad9ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123524#discussion_r634477233
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
> @@ -3,7 +3,6 @@
>  let
>  
>    useLLVM = stdenv.hostPlatform.useLLVM or false;
> -  isDarwin = stdenv.hostPlatform.isDarwin;
>    bareMetal = stdenv.hostPlatform.parsed.kernel.name == "none";

What if you did?
```suggestion
  isNewDarwinBootstrap = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
  bareMetal = stdenv.hostPlatform.parsed.kernel.name == "none";
```
and then `isDarwin -> `isNewDarwinBootstrap` everywhere below? I'm excited about just being able to use `useLLVM` on darwin with a `linker = "cctools"` override, but what you wrote below I think makes us a bit farther from that?

To be extra clear, I *thtink* you can also do
```nix
  # What I believe you called it for LLVM 7
  standalone = useLLVM || isNewDarwinBootstrap;
```
and use that to rewrite every usage of `useLLVM` and `isNewDarwinBootstrap` below?

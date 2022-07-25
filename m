From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: enable stripping for cross-compilers
Date: Mon, 25 Jul 2022 09:45:58 +0000
Message-ID: <182513.rc928676165@nixpkgs.nixlore.dev>
In-Reply-To: <182513.patch.eece5d0dc0bb@nixpkgs.nixlore.dev>
References: <182513@nixpkgs.nixlore.dev> <182513.patch.eece5d0dc0bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182513#discussion_r928676165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12955,9 +12955,9 @@ with pkgs;
>    clangMultiStdenv = overrideCC stdenv buildPackages.clang_multi;
>    multiStdenv = if stdenv.cc.isClang then clangMultiStdenv else gccMultiStdenv;
>  
> -  gcc_debug = lowPrio (wrapCC (gcc.cc.override {
> -    stripped = false;
> -  }));
> +  gcc_debug = lowPrio (wrapCC (gcc.cc.overrideAttrs (oa: {

```suggestion
  gcc_debug = lowPrio (wrapCC (gcc.cc.overrideAttrs (_: {
```

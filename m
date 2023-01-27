From: "boeyms" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.dtrace: Fix failing build
Date: Fri, 27 Jan 2023 01:16:36 +0000
Message-ID: <212096.rc1088495623@nixpkgs.nixlore.dev>
In-Reply-To: <212096.rc1088297542@nixpkgs.nixlore.dev>
References: <212096@nixpkgs.nixlore.dev> <212096.rc1088297542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212096#discussion_r1088495623
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/dtrace/default.nix b/pkgs/os-specific/darwin/apple-source-releases/dtrace/default.nix
> @@ -1,9 +1,11 @@
> [...]
> +, CoreSymbolication     # Reverse-engineered private framework headers
> +, CoreSymbolicationStub # Dylib symbol stub
>  , xnu, bison, flex, darling, stdenv, fixDarwinDylibNames }:
>  
>  appleDerivation {
>    nativeBuildInputs = [ xcbuildHook flex bison fixDarwinDylibNames ];
> -  buildInputs = [ CoreSymbolication darling xnu ];
> +  buildInputs = [ CoreSymbolication CoreSymbolicationStub darling xnu ];

Oh.  I thought that there must have been something in addition to the expression language's laziness at play, because otherwise I figured that there would just be
```
{ pkgs }:

# optional, to enable `packageFoo` instead of `pkgs.packageFoo`
with pkgs;
...
```
all over the place, but issue comments and the code itself suggested to me that that's frowned upon.

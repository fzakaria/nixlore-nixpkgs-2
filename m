From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.dtrace: Fix failing build
Date: Thu, 26 Jan 2023 20:14:30 +0000
Message-ID: <212096.rc1088297542@nixpkgs.nixlore.dev>
In-Reply-To: <212096.patch.fbaface6fff9@nixpkgs.nixlore.dev>
References: <212096@nixpkgs.nixlore.dev> <212096.patch.fbaface6fff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212096#discussion_r1088297542
X-GitHub-Login: wegank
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

It should also be possible to do something like

```suggestion
  buildInputs = [ CoreSymbolication apple_sdk.frameworks.CoreSymbolication darling xnu ];
```

so that the changes remain in a single file.

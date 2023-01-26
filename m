From: "boeyms" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.dtrace: Fix failing build
Date: Thu, 26 Jan 2023 20:27:14 +0000
Message-ID: <212096.rc1088308011@nixpkgs.nixlore.dev>
In-Reply-To: <212096.rc1088297542@nixpkgs.nixlore.dev>
References: <212096@nixpkgs.nixlore.dev> <212096.rc1088297542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212096#discussion_r1088308011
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

Sure; I assume you're saying that it's preferable to pass in the "larger" `apple_sdk` as an argument in order to keep the code simpler.

I did it this way to keep the size of the new argument "smaller", in whatever sense `CoreSymbolicationStub` would be smaller than `apple_sdk`, but I don't know how to assess when a "larger" argument would actually be a problem to care about.  If you're able to point me at anything that would help me understand that, I'd appreciate it greatly.

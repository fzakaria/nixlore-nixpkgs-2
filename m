From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfis: fix build on aarch64-darwin
Date: Thu, 10 Nov 2022 10:21:31 +0000
Message-ID: <198941.rc1018916779@nixpkgs.nixlore.dev>
In-Reply-To: <198941.patch.dfa4b8985283@nixpkgs.nixlore.dev>
References: <198941@nixpkgs.nixlore.dev> <198941.patch.dfa4b8985283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198941#discussion_r1018916779
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/alfis/default.nix b/pkgs/applications/blockchains/alfis/default.nix
> @@ -36,6 +41,9 @@ rustPlatform.buildRustPackage rec {
>      ++ lib.optional (withGui && stdenv.isLinux) webkitgtk
>      ++ lib.optionals (withGui && stdenv.isDarwin) [ Cocoa WebKit ];
>  
> +  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64)
> +    "-DOBJC_OLD_DISPATCH_PROTOTYPES=1";

How would this even work? In my testing (for another project) `OBJC_OLD_DISPATCH_PROTOTYPES` was ignored by the compiler for arm64 targets (it assumed it's 0). Therefore that project had to cast all calls.

The PR description you provide also suggests it gets ignored on arm64; however, here you explicitly set it for arm64 (where it should be a no-op to my understanding, even if the apple headers suggest otherwise).

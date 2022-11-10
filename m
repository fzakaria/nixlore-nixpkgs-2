From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfis: fix build on aarch64-darwin
Date: Thu, 10 Nov 2022 11:16:19 +0000
Message-ID: <198941.rc1018972964@nixpkgs.nixlore.dev>
In-Reply-To: <198941.rc1018916779@nixpkgs.nixlore.dev>
References: <198941@nixpkgs.nixlore.dev> <198941.rc1018916779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198941#discussion_r1018972964
X-GitHub-Login: wegank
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

Oh, I didn't mean to put that in the commit. Sorry!

From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] collection: format, fix cross-compile, cleanups, etc.
Date: Fri, 05 Mar 2021 16:42:41 +0000
Message-ID: <115197.rc588457397@nixpkgs.nixlore.dev>
In-Reply-To: <115197.rc588396900@nixpkgs.nixlore.dev>
References: <115197@nixpkgs.nixlore.dev> <115197.rc588396900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115197#discussion_r588457397
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wrangler/default.nix b/pkgs/development/tools/wrangler/default.nix
> @@ -13,15 +13,11 @@ rustPlatform.buildRustPackage rec {
> [...]
>    buildInputs = lib.optionals stdenv.isLinux [ openssl ]
> -    ++ lib.optionals stdenv.isDarwin [
> -      curl
> -      darwin.apple_sdk.frameworks.Security
> -      darwin.apple_sdk.frameworks.CoreServices
> -      darwin.apple_sdk.frameworks.CoreFoundation
> -    ];
> +    ++ lib.optionals stdenv.isDarwin [ curl CoreFoundation CoreServices Security ];

Without curl on darwin:
```
       >   = note: ld: library not found for -lcurl
       >           clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
       >           
       >
       > error: aborting due to previous error
       >
       > error: could not compile `wrangler`
       >
       > To learn more, run the command again with --verbose.
       For full logs, run 'nix log /nix/store/qja5q76kd8bjzj8y4f58d8g8wv5c7zww-wrangler-1.13.0.drv'.
```

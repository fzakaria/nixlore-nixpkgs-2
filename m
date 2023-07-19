From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Wed, 19 Jul 2023 19:52:36 +0000
Message-ID: <134463.rc1268603281@nixpkgs.nixlore.dev>
In-Reply-To: <134463.rc1267514085@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev> <134463.rc1267514085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#discussion_r1268603281
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -31,52 +55,52 @@ rec {
> [...]
> +      } // lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
>          configureFlags = (args.configureFlags or []) ++ [
>              "--disable-shared" # brrr...
>            ];
> -      });
> -    };
> +      }));
> +    } // lib.optionalAttrs (stdenv0.hostPlatform.libc == "libc") {

He did mean glibc https://github.com/NixOS/nixpkgs/pull/134923#discussion_r693084820

> since that one had the typo, neither is doing anything.

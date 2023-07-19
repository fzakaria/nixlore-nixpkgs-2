From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Wed, 19 Jul 2023 04:08:09 +0000
Message-ID: <134463.rc1267514085@nixpkgs.nixlore.dev>
In-Reply-To: <134463.patch.f110a182a660@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev> <134463.patch.f110a182a660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#discussion_r1267514085
X-GitHub-Login: ghost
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

@Ericson2314 did you mean `"glibc"` here instead of `"libc"`?

@picostove [reports](https://github.com/NixOS/nixpkgs/issues/244232#issuecomment-1641377683) that changing it fixes #244232.

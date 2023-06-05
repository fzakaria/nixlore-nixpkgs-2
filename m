From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Mon, 05 Jun 2023 08:33:26 +0000
Message-ID: <235990.rc1217722028@nixpkgs.nixlore.dev>
In-Reply-To: <235990.patch.fd8e2ca0df35@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev> <235990.patch.fd8e2ca0df35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#discussion_r1217722028
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -95,18 +95,20 @@ rec {
> [...]
> -          substitutions = {
> -            libsystem = "${stdenv.cc.libc}/lib/libSystem.B.dylib";
> -          };
> -        } ./darwin/portable-libsystem.sh)
> -      ];
> -    });
> +      nativeBuildInputs = (finalAttrs.nativeBuildInputs or [])
> +        ++ lib.optional stdenv.hasCC [

This change needs to be explained in the commit message.

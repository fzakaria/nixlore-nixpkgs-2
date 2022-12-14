From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: handle `env` gracefully
Date: Wed, 14 Dec 2022 01:22:19 +0000
Message-ID: <205944.rc1047912547@nixpkgs.nixlore.dev>
In-Reply-To: <205944.patch.e14de22618dc@nixpkgs.nixlore.dev>
References: <205944@nixpkgs.nixlore.dev> <205944.patch.e14de22618dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205944#discussion_r1047912547
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -298,7 +298,10 @@ else let
>            then attrs.name + hostSuffix
>            else "${attrs.pname}${staticMarker}${hostSuffix}-${attrs.version}"
>          );
> -    }) // lib.optionalAttrs (envIsExportable && __structuredAttrs) { env = checkedEnv; } // {
> +      }) // lib.optionalAttrs __structuredAttrs {
> +        env = assert lib.assertMsg envIsExportable "When using structured attributes, `env` must be an attribute set of environment variables.";

Can it be done in checkedEnv

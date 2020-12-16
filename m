From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: Big Sur-compatible stdenv bootstrap
Date: Wed, 16 Dec 2020 10:24:04 +0000
Message-ID: <107013.rc544181314@nixpkgs.nixlore.dev>
In-Reply-To: <107013.patch.34c8fae43997@nixpkgs.nixlore.dev>
References: <107013@nixpkgs.nixlore.dev> <107013.patch.34c8fae43997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107013#discussion_r544181314
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -167,19 +167,50 @@ in rec {
> [...]
>              ln -s ${bootstrapTools}/include-Libsystem $out/include
>            '';
>          };
> -        dyld = bootstrapTools;
> +
> +        darwin-stubs = super.darwin.darwin-stubs.override { inherit (self) stdenv fetchurl; };
> +
> +        dyld = { name = "bootstrap-stage0-dyld"; outPath = bootstrapTools; };

For consistency might be good to also only expose lib and include here.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Mon, 17 Jul 2023 16:00:19 +0000
Message-ID: <243298.rc1265581515@nixpkgs.nixlore.dev>
In-Reply-To: <243298.patch.8895d5561454@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev> <243298.patch.8895d5561454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#discussion_r1265581515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -1,65 +1,146 @@
> [...]
> +, qtx11extras
>  , nixosTests
> +, darwin
>  }:
>  
> -mkDerivation rec {
> +let
> +  stdenv' = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;

```suggestion
  stdenv' = darwin.apple_sdk_11_0.stdenv;
```
the implementation is already doing this

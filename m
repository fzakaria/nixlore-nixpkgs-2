From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfis: fix build on aarch64-darwin
Date: Tue, 01 Nov 2022 15:52:05 +0000
Message-ID: <198941.rc1010596857@nixpkgs.nixlore.dev>
In-Reply-To: <198941.patch.dfa4b8985283@nixpkgs.nixlore.dev>
References: <198941@nixpkgs.nixlore.dev> <198941.patch.dfa4b8985283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198941#discussion_r1010596857
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/alfis/default.nix b/pkgs/applications/blockchains/alfis/default.nix
> @@ -23,7 +23,12 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-E0n1keNk5jNnErNvYhb8oe26kK9Opl+IJ5zpsvrqS84=";
>    };
>  
> -  cargoSha256 = "sha256-kbo3OMLYA/5xctz/YhQNd8IYlyCQB7D/8rCHZwjvlMI=";
> +  # https://github.com/Boscop/web-view/issues/292
> +  cargoPatches = [
> +    ./webview-sys.patch

This change should probably be submitted upstream and `fetchpatch`'ed here.

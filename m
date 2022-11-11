From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfis: fix build on aarch64-darwin
Date: Fri, 11 Nov 2022 08:07:21 +0000
Message-ID: <198941.rc1019972857@nixpkgs.nixlore.dev>
In-Reply-To: <198941.rc1010596857@nixpkgs.nixlore.dev>
References: <198941@nixpkgs.nixlore.dev> <198941.rc1010596857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198941#discussion_r1019972857
X-GitHub-Login: wegank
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

Opened PR at Revertron/Alfis#320.

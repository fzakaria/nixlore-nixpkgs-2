From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: remove patch
Date: Wed, 20 Oct 2021 05:48:17 +0000
Message-ID: <142265.rc732433359@nixpkgs.nixlore.dev>
In-Reply-To: <142265.patch.0fe0a8383513@nixpkgs.nixlore.dev>
References: <142265@nixpkgs.nixlore.dev> <142265.patch.0fe0a8383513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142265#discussion_r732433359
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -16,18 +16,19 @@ rustPlatform.buildRustPackage rec {
> [...]
>    cargoSha256 = "sha256-mcx+qUtTUxeYP0PeJp1eOQwsdS6PPUx/m7TfAyqFiIM=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin [ Security ];
>  
> +  cargoBuildFlags = [ "--no-default-features" "--features=socks" ];
> +
> +  cargoTestFlags = cargoBuildFlags;
> +

Thanks, I didn't get the same cargoBuildFlags invokation to build with my last update.

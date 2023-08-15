From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gptman: 0.8.3 -> 1.0.1
Date: Tue, 15 Aug 2023 02:35:05 +0000
Message-ID: <249027.rc1294130472@nixpkgs.nixlore.dev>
In-Reply-To: <249027.rc1294125333@nixpkgs.nixlore.dev>
References: <249027@nixpkgs.nixlore.dev> <249027.rc1294125333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249027#discussion_r1294130472
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gptman/default.nix b/pkgs/tools/system/gptman/default.nix
> @@ -1,23 +1,31 @@
> [...]
> -  cargoSha256 = "sha256-3PRGPZGymccRo9dtQZgMMEL29x+GiUkTzgc8uAB/ocQ=";
> +  cargoHash = "sha256-voslPSh7n31cGTKaayKXomgiXWVTutuc4FxfnZUDejc=";
>  
>    buildInputs = lib.optional stdenv.isDarwin libiconv;
>  
> +  cargoBuildFlags = [ "--all-features" ];
> +
> +  cargoTestFlags = [ "--workspace" "--all-features" ];

I'm OK with enabling `cli` feature only. But I think it's better to stay in line with upstream. See https://github.com/rust-disk-partition-management/gptman/blob/b0c3567c19c1b23f95b5de665a58d611301e3706/.github/workflows/release.yml#L25.

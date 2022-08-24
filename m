From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.39.1 -> 0.40.0
Date: Wed, 24 Aug 2022 21:18:42 +0000
Message-ID: <188095.rc954309777@nixpkgs.nixlore.dev>
In-Reply-To: <188095.patch.153f2f6f067d@nixpkgs.nixlore.dev>
References: <188095@nixpkgs.nixlore.dev> <188095.patch.153f2f6f067d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188095#discussion_r954309777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -31,6 +36,18 @@ rustPlatform.buildRustPackage rec {
>      "--skip=traps::parse_dwarf_info"
>    ];
>  
> +  postInstall = ''
> +    # move libs from out to dev
> +    install -d -m 0755 $dev/lib
> +    install -m 0755 $out/lib/* $dev/lib
> +    rm -r $out/lib

Please use outputLib

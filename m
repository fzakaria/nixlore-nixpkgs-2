From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drill: specify license
Date: Wed, 20 Oct 2021 07:18:35 +0000
Message-ID: <141994.rc732479921@nixpkgs.nixlore.dev>
In-Reply-To: <141994.rc730439352@nixpkgs.nixlore.dev>
References: <141994@nixpkgs.nixlore.dev> <141994.rc730439352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141994#discussion_r732479921
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/drill/default.nix b/pkgs/tools/networking/drill/default.nix
> @@ -19,15 +20,21 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    ++ lib.optionals stdenv.isLinux [ openssl ]
> -    ++ lib.optionals stdenv.isDarwin [ Security ];
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +  ] ++ lib.optionals stdenv.isLinux [

Thanks, removed.

From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: Fix build on darwin
Date: Wed, 30 Dec 2020 02:53:26 +0000
Message-ID: <107934.rc549918066@nixpkgs.nixlore.dev>
In-Reply-To: <107934.patch.a69b5bf7ec4a@nixpkgs.nixlore.dev>
References: <107934@nixpkgs.nixlore.dev> <107934.patch.a69b5bf7ec4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107934#discussion_r549918066
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
> @@ -14,14 +14,14 @@ rustPlatform.buildRustPackage rec {
>    cargoSha256 = "mitUyf/z7EgjKzFy8ZER8Ceoe9tk6r0ctSYdDG87rIU=";
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ openssl ];
> +  buildInputs = [ openssl ]
> +    ++ stdenv.lib.optionals stdenv.isDarwin [ Security ];

Just use `lib.optionals` instead of `stdenv.lib.optionals` and you don't need to replace `lib` with `stdenv` on lines 1 and 23

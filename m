From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: Fix build on darwin
Date: Fri, 01 Jan 2021 02:27:33 +0000
Message-ID: <107934.rc550720657@nixpkgs.nixlore.dev>
In-Reply-To: <107934.rc549918066@nixpkgs.nixlore.dev>
References: <107934@nixpkgs.nixlore.dev> <107934.rc549918066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107934#discussion_r550720657
X-GitHub-Login: SuperSandro2000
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

I think we need a rfc which says which way is right. There are many packages doing it either way right now and the diff would be at most one line shorter which does not matter tbh.

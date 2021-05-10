From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nym: fix build on darwin
Date: Mon, 10 May 2021 22:35:04 +0000
Message-ID: <122493.rc629725890@nixpkgs.nixlore.dev>
In-Reply-To: <122493.patch.0d3bc3db3e5c@nixpkgs.nixlore.dev>
References: <122493@nixpkgs.nixlore.dev> <122493.patch.0d3bc3db3e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122493#discussion_r629725890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nym/default.nix b/pkgs/applications/networking/nym/default.nix
> @@ -20,7 +23,7 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ openssl ];
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security libiconv ];
>  
>    patches = [ ./ignore-networking-tests.patch ];
>    checkType = "debug";

Can you update platforms to all?

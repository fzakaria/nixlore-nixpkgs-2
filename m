From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-generate: 0.5.3 -> 0.11.0
Date: Tue, 06 Jul 2021 00:11:58 +0000
Message-ID: <129345.rc664162396@nixpkgs.nixlore.dev>
In-Reply-To: <129345.patch.43b4bc8c609f@nixpkgs.nixlore.dev>
References: <129345@nixpkgs.nixlore.dev> <129345.patch.43b4bc8c609f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129345#discussion_r664162396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-generate/default.nix b/pkgs/development/tools/rust/cargo-generate/default.nix
> @@ -2,27 +2,23 @@
> [...]
>      ++ lib.optionals stdenv.isDarwin [ Security libiconv curl ];
>  
> -  preCheck = ''
> -    export HOME=$(mktemp -d) USER=nixbld
> -    git config --global user.name Nixbld
> -    git config --global user.email nixbld@localhost.localnet
> -  '';
> +  doCheck = false;

Please add a comment why tests are disabled.

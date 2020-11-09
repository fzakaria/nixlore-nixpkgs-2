From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Mon, 09 Nov 2020 15:18:00 +0000
Message-ID: <102763.rc519890818@nixpkgs.nixlore.dev>
In-Reply-To: <102763.rc519837925@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.rc519837925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r519890818
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -49,6 +51,8 @@ in rustPlatform.buildRustPackage {
>    pname = "tree-sitter";
>    inherit src version cargoSha256;
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

I can testify that the build process indeed fails without it on MacOS. This dependency seem to be typical for Rust packages, like `bat` or `git-and-tools.delta`.

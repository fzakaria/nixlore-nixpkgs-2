From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Mon, 09 Nov 2020 19:28:50 +0000
Message-ID: <102763.rc520066472@nixpkgs.nixlore.dev>
In-Reply-To: <102763.rc519837925@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.rc519837925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r520066472
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -49,6 +51,8 @@ in rustPlatform.buildRustPackage {
>    pname = "tree-sitter";
>    inherit src version cargoSha256;
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

@NickHu 4d8adccab694baf4d413e8feef308c9b1da2d507 builds on macOS 👍

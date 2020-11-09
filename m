From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Mon, 09 Nov 2020 14:05:32 +0000
Message-ID: <102763.rc519837925@nixpkgs.nixlore.dev>
In-Reply-To: <102763.patch.a63c72212cb6@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.patch.a63c72212cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r519837925
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -49,6 +51,8 @@ in rustPlatform.buildRustPackage {
>    pname = "tree-sitter";
>    inherit src version cargoSha256;
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

Not sure if this should be `darwin.apple_sdk.frameworks.Security` or `darwin.Security`; I have no way to test.

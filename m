From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Wed, 04 Nov 2020 14:40:05 +0000
Message-ID: <102763.rc517391750@nixpkgs.nixlore.dev>
In-Reply-To: <102763.patch.a63c72212cb6@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.patch.a63c72212cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r517391750
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -68,6 +68,11 @@ in rustPlatform.buildRustPackage {
>      bash ./script/build-wasm --debug
>    '';
>  
> +  postInstall = ''
> +    export PREFIX=$out
> +    make install

that looks wrong. make install should be called by default. If you need to export PREFIX, it can be done via configureFlags.

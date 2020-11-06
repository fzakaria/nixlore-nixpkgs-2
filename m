From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Fri, 06 Nov 2020 00:49:46 +0000
Message-ID: <102763.rc518458663@nixpkgs.nixlore.dev>
In-Reply-To: <102763.rc517391750@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.rc517391750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r518458663
X-GitHub-Login: NickHu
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

I went to the liberty of addressing this in a follow-up commit; thanks for your contribution @colemickens!

@teto can you re-review and then I can merge?

From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Wed, 04 Nov 2020 16:18:57 +0000
Message-ID: <102763.rc517464392@nixpkgs.nixlore.dev>
In-Reply-To: <102763.rc517391750@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.rc517391750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r517464392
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

In the arch community repo they package the shared library https://www.archlinux.org/packages/community/x86_64/tree-sitter/files/ (~~I'm actually a little confounded as to why the static libraries do not appear in this file listing because the PKGBUILD seems to just run `make install` also https://github.com/archlinux/svntogit-community/blob/b7a0f60fa46355ee73ac42ddf4fb419832bfeafe/trunk/PKGBUILD#L30~~ Arch makepkg strips static libraries by default)

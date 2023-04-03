From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.jinx: build .so file
Date: Mon, 03 Apr 2023 18:53:38 +0000
Message-ID: <224238.rc1156341609@nixpkgs.nixlore.dev>
In-Reply-To: <224238.rc1155337113@nixpkgs.nixlore.dev>
References: <224238@nixpkgs.nixlore.dev> <224238.rc1155337113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224238#discussion_r1156341609
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
> @@ -106,6 +106,30 @@ self: let
> [...]
> +        nativeBuildInputs = [
> +            pkgs.pkg-config
> +        ];
> +
> +        buildInputs = old.buildInputs ++ [ pkgs.enchant2 ];
> +
> +        postBuild = ''
> +          $CC -O2 -Wall -Wextra -fPIC -shared -o jinx-mod.so jinx-mod.c $($PKG_CONFIG --cflags --libs enchant-2)

Since stdenv handles -L, I think it's better to not do it manually.

Maybe people more expericed in C and stdenv have some comments. @NickCao @alyssais

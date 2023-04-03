From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.jinx: build .so file
Date: Mon, 03 Apr 2023 18:58:24 +0000
Message-ID: <224238.rc1156345709@nixpkgs.nixlore.dev>
In-Reply-To: <224238.patch.1b5ba6d5bd22@nixpkgs.nixlore.dev>
References: <224238@nixpkgs.nixlore.dev> <224238.patch.1b5ba6d5bd22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224238#discussion_r1156345709
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -314,6 +314,33 @@ let
> [...]
> +            NIX_CFLAGS_COMPILE="$($PKG_CONFIG --cflags enchant-2) $NIX_CFLAGS_COMPILE"
> +            $CC -shared -o jinx-mod.so jinx-mod.c -lenchant-2
> +            popd
> +          '';
> +
> +          postInstall = (old.postInstall or "") + "\n" + ''
> +            pushd source
> +            outd=$(echo $out/share/emacs/site-lisp/elpa/jinx-**)

Also changing `**` here would be good.

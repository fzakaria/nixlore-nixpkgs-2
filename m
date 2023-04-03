From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.jinx: build .so file
Date: Mon, 03 Apr 2023 18:19:19 +0000
Message-ID: <224238.rc1156301068@nixpkgs.nixlore.dev>
In-Reply-To: <224238.patch.1b5ba6d5bd22@nixpkgs.nixlore.dev>
References: <224238@nixpkgs.nixlore.dev> <224238.patch.1b5ba6d5bd22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224238#discussion_r1156301068
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
> @@ -106,6 +106,31 @@ self: let
> [...]
> +          NIX_CFLAGS_COMPILE="$($PKG_CONFIG --cflags enchant-2) $NIX_CFLAGS_COMPILE"
> +          $CC -shared -o jinx-mod.so jinx-mod.c -lenchant-2
> +        '';
> +
> +        postInstall = (old.postInstall or "") + "\n" + ''
> +          outd=$(echo $out/share/emacs/site-lisp/elpa/jinx-**)
> +          install -m444 --target-directory=$outd jinx-mod.so
> +          rm $outd/jinx-mod.c $outd/emacs-module.h

```suggestion
          outd=$out/share/emacs/site-lisp/elpa/jinx-*
          install -m444 -t $outd jinx-mod.so
          rm $outd/jinx-mod.c $outd/emacs-module.h
```

If you want to match files recursively by using `**`, it is not needed.  And I am not sure if shell option `globstar` is enabled.

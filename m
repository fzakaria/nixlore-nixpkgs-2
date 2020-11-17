From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add nativeComp packaging infrastructure
Date: Tue, 17 Nov 2020 00:35:30 +0000
Message-ID: <104010.rc524808078@nixpkgs.nixlore.dev>
In-Reply-To: <104010.patch.a7cb8e36ac17@nixpkgs.nixlore.dev>
References: <104010@nixpkgs.nixlore.dev> <104010.patch.a7cb8e36ac17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104010#discussion_r524808078
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/generic.nix b/pkgs/build-support/emacs/generic.nix
> @@ -60,8 +60,35 @@ stdenv.mkDerivation ({
> [...]
> +  dontPatchELF = true;
> +  dontStrip = true;
> +
>    postInstall = ''
> -    find $out/share/emacs -type f -name '*.el' -print0 | xargs -0 -n 1 -I {} -P $NIX_BUILD_CORES sh -c "emacs --batch -f batch-native-compile {} || true"
> +    find $out/share/emacs -type f -name '*.el' -print0 \
> +      | xargs -0 -n 1 -I {} -P $NIX_BUILD_CORES sh -c \
> +          "emacs --batch --eval=\"(add-to-list 'comp-eln-load-path \\\"$out/share/emacs/native-lisp/\\\")\" -f batch-native-compile {} || true"

If our `site-start.el` is loaded, we may not have to set `comp-eln-load-path` here.

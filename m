From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add nativeComp packaging infrastructure
Date: Tue, 17 Nov 2020 00:32:06 +0000
Message-ID: <104010.rc524807043@nixpkgs.nixlore.dev>
In-Reply-To: <104010.patch.a7cb8e36ac17@nixpkgs.nixlore.dev>
References: <104010@nixpkgs.nixlore.dev> <104010.patch.a7cb8e36ac17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104010#discussion_r524807043
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/generic.nix b/pkgs/build-support/emacs/generic.nix
> @@ -60,8 +60,35 @@ stdenv.mkDerivation ({
> [...]
> -    find $out/share/emacs -type f -name '*.el' -print0 | xargs -0 -n 1 -I {} -P $NIX_BUILD_CORES sh -c "emacs --batch -f batch-native-compile {} || true"
> +    find $out/share/emacs -type f -name '*.el' -print0 \
> +      | xargs -0 -n 1 -I {} -P $NIX_BUILD_CORES sh -c \
> +          "emacs --batch --eval=\"(add-to-list 'comp-eln-load-path \\\"$out/share/emacs/native-lisp/\\\")\" -f batch-native-compile {} || true"
> +  '';
> +
> +  # Like patchELF in pkgs/development/tools/misc/patchelf/setup-hook.sh, except
> +  # we skip native-comp binaries.

I'm not sure this is necessary, but the `patchELF` hook is running on `.eln` files and I was concerned that would affect the file hash. Looking at this now, I think we can get rid of it as I believe the content hash is generated from the elisp file and not the resulting .eln.

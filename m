From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: fix darwin build
Date: Mon, 07 Jun 2021 15:22:03 +0000
Message-ID: <126082.rc646696628@nixpkgs.nixlore.dev>
In-Reply-To: <126082.patch.c6598c61e741@nixpkgs.nixlore.dev>
References: <126082@nixpkgs.nixlore.dev> <126082.patch.c6598c61e741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126082#discussion_r646696628
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
> @@ -129,22 +129,42 @@ let lispPackages = rec {
> [...]
> +          nix_lisp_build_system nyxt/gi-gtk-application \
> +            "(asdf/system:component-entry-point (asdf:find-system :nyxt/gi-gtk-application))" \
> +            "" \
> +            "(format *error-output* \"Alien objects:~%~s~%\" sb-alien::*shared-objects*)"
>          ' "$out/bin/nyxt-lisp-launcher.sh"
> -        cp "$out/lib/common-lisp/nyxt/nyxt" "$out/bin/"
> +
> +        mv "$out/lib/common-lisp/nyxt/nyxt" "$out/bin/"

Replaces the GTK backend with the GI-GTK one.

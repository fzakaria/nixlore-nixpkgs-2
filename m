From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.pikchr-mode: replace program
Date: Sat, 26 Aug 2023 23:08:16 +0000
Message-ID: <245434.rc1306575075@nixpkgs.nixlore.dev>
In-Reply-To: <245434.patch.1159c64f588a@nixpkgs.nixlore.dev>
References: <245434@nixpkgs.nixlore.dev> <245434.patch.1159c64f588a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245434#discussion_r1306575075
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -474,6 +474,13 @@ let
>          # part of a larger package
>          notmuch = dontConfigure super.notmuch;
>  
> +        pikchr-mode = super.pikchr-mode.overrideAttrs (attrs: {
> +          postPatch = attrs.postPatch or "" + ''
> +            substituteInPlace pikchr-mode.el \
> +              --replace '"pikchr")' '"${lib.getExe pkgs.pikchr}")'

Would you mind adding `meta.mainProgram` to pikchr?

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Elisp updates
Date: Sat, 12 Nov 2022 13:51:36 +0000
Message-ID: <200190.rc1020763523@nixpkgs.nixlore.dev>
In-Reply-To: <200190.rc1020758763@nixpkgs.nixlore.dev>
References: <200190@nixpkgs.nixlore.dev> <200190.rc1020758763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200190#discussion_r1020763523
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/cask/default.nix b/pkgs/applications/editors/emacs/elisp-packages/cask/default.nix
> @@ -30,27 +54,27 @@ stdenv.mkDerivation rec {
> [...]
> +    install -Dm555 -t $out/share/emacs/site-lisp/cask/bin bin/cask
> +    ln -s $out/share/emacs/site-lisp/cask/bin/cask $out/bin/cask
>  
>      runHook postInstall
>    '';
>  
> +  postFixup = ''
> +    touch $out/.no-upgrade

It came from the old expression, and it was used to avoid auto-upgrade.

Now I am feeling inclined to remove it for good.

From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.pdf-tools: Remove references to dev outputs in epdfinfo
Date: Thu, 04 Mar 2021 18:40:05 +0000
Message-ID: <114484.rc587722662@nixpkgs.nixlore.dev>
In-Reply-To: <114484.patch.32b5534f7333@nixpkgs.nixlore.dev>
References: <114484@nixpkgs.nixlore.dev> <114484.patch.32b5534f7333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114484#discussion_r587722662
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
> @@ -132,9 +132,24 @@ let
> [...]
> +            pkgs.pkg-config
> +            pkgs.removeReferencesTo
> +          ];
> +          buildInputs = old.buildInputs ++ [ pkgs.libpng pkgs.zlib pkgs.poppler ];
> +          preBuild = ''
> +            make server/epdfinfo
> +            remove-references-to \
> +              -t ${pkgs.stdenv.cc.libc.dev} \

@adisbladis This seems to break on darwin with `attribute 'dev' missing` on latest `nixpkgs-unstable`.

Should this one be optional? Is there a similar but different dev to remove references to on darwin?

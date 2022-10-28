From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.idris2-mode: init at 1.1
Date: Fri, 28 Oct 2022 00:04:16 +0000
Message-ID: <198162.rc1007471836@nixpkgs.nixlore.dev>
In-Reply-To: <198162.patch.db7ebddc7f9b@nixpkgs.nixlore.dev>
References: <198162@nixpkgs.nixlore.dev> <198162.patch.db7ebddc7f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198162#discussion_r1007471836
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/idris2-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/idris2-mode/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildInputs = [
> +    emacs
> +  ] ++ propagatedUserEnvPkgs;
> +
> +  propagatedUserEnvPkgs = with emacs.pkgs; [
> +    prop-menu
> +  ];

Please use callPackage style dependency injection and not `with emacs.pkgs; ...`.

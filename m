From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsp-bridge: init at 20230104
Date: Sun, 12 Mar 2023 12:47:53 +0000
Message-ID: <209652.rc1133249201@nixpkgs.nixlore.dev>
In-Reply-To: <209652.rc1097952939@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev> <209652.rc1097952939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652#discussion_r1133249201
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +
> +let
> +  rev = "7dfeeb640d14697755e2ac7997af0ec6c413197f";
> +  python = python3.withPackages (ps: with ps; [ epc orjson sexpdata six ]);
> +in trivialBuild {
> +  pname = "lsp-bridge";
> +  version = "20230104";

If using `trivialBuild`, `unstable-YYYY-MM-DD` is probably the best choice to fit in with the rest of nixpkgs, but if we want to generate ELPAs we need to fit the format expected by Emacs: https://github.com/emacs-mirror/emacs/blob/master/lisp/subr.el#L6670-L6751 (which is typically just the date shoehorned into a MAJOR.MINOR version).

See https://github.com/melpa/melpa/issues/2944

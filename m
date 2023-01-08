From: "fmarl" <fmarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsp-bridge: init at 20230104
Date: Sun, 08 Jan 2023 13:45:06 +0000
Message-ID: <209652.rc1064145464@nixpkgs.nixlore.dev>
In-Reply-To: <209652.rc1064125086@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev> <209652.rc1064125086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652#discussion_r1064145464
X-GitHub-Login: fmarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  postInstall = with python310Packages; ''
> +          wrapProgram $out/share/emacs/site-lisp/lsp_bridge.py \
> +              --prefix PYTHONPATH : "${python310}" \
> +              --prefix PYTHONPATH : "${epc}" \
> +              --prefix PYTHONPATH : "${orjson}" \
> +              --prefix PYTHONPATH : "${sexpdata}" \
> +              --prefix PYTHONPATH : "${six}";

This works like a charm. Thanks for your great support! :)

From: "fmarl" <fmarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsp-bridge: init at 20230104
Date: Sun, 08 Jan 2023 12:05:48 +0000
Message-ID: <209652.rc1064131104@nixpkgs.nixlore.dev>
In-Reply-To: <209652.rc1064125086@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev> <209652.rc1064125086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652#discussion_r1064131104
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

Understood, didn't knew that. My first attempt to solve this, before using this wrapper, was to use propagatedBuildInputs. But it doesn't pull in these python packages as runtime dependeny, even when using

`
(python3.withPackages (ps: with ps; [ epc orjson sexpdata six ]))
`

Do you have a tip for me or could me point in the right direction?

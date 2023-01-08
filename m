From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lsp-bridge: init at 20230104
Date: Sun, 08 Jan 2023 12:50:24 +0000
Message-ID: <209652.rc1064137713@nixpkgs.nixlore.dev>
In-Reply-To: <209652.rc1064125086@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev> <209652.rc1064125086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652#discussion_r1064137713
X-GitHub-Login: adisbladis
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

> Understood, didn't knew that.

Very few people do, it's one of really sharp edges integrating Nix/Python. 

This is totally untested, but something along these lines:
``` nix
let
  python = python3.withPackages (ps: with ps; [ epc orjson sexpdata six ]);
in
stdenv.mkDerivation {
  postPatch = ''
    substituteInPlace lsp-bridge.el --replace '(defcustom lsp-bridge-python-command (if (memq system-type '(cygwin windows-nt ms-dos)) "python.exe" "python3")' '(defcustom lsp-bridge-python-command "${python.interpreter}")'
  '';
}
```

That way lsp-bridge simply executes the wrapped interpreter and then we don't have to deal with `PYTHONPATH` at all :)

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 03:05:59 +0000
Message-ID: <91342.rc448722730@nixpkgs.nixlore.dev>
In-Reply-To: <91342.patch.0a49a0904a06@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev> <91342.patch.0a49a0904a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#discussion_r448722730
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +, fetchurl
> +, maturin
> +, pip
> +, pytest
> +, python
> +, pythonRecompileBytecodeHook

IIRC, the hook is there for all buildPython{Application,Packages}, it's just default to `dontUsePythonRecompileBytecode = true;` due to too many package regressions.

In fact, there's no way to reverse it currently https://github.com/NixOS/nixpkgs/blob/42ea899130764441776dc6932eaa1de165eae873/pkgs/development/interpreters/python/mk-python-derivation.nix#L169
```suggestion
```

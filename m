From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Wed, 09 Aug 2023 00:43:13 +0000
Message-ID: <244612.c1670492289@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#issuecomment-1670492289
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if the environment is pure in the standard sense, if you start that nix shell in a directory that contains a conda or virtual environment (things that happen regularly especially to non-NixOS users) then you will get the wrong python using this approach. I tried to demonstrate the issue but the PR that introduced this landed July 25th, so it will be in the next version. https://github.com/rstudio/reticulate/commit/029aa2c430dcf5904a6ab4172277759dc7199dd6.

@Kupac's demonstration involved having previously used reticulate before nix in which case reticulate's created venvs take precedence over a python found on PATH. Again it can happen if you are either new to nix or work with others who don't use nix and periodically need to reproduce things their way. This could lead to counterintuitive behaviour.

Another thing to note is that this PR does not allow reticulate to find numpy. You can demonstrate using the current version of nixpkgs with:
```
nix-shell -p R rPackages.reticulate python3 #this equivalently puts python on the PATH
R
library(reticulate)
x <- matrix(1:5)
py_run_string("print(r.x)")
```
yields an error
```
Error: RuntimeError: Required version of NumPy not available: installation of Numpy >= 1.6 not found
Run `reticulate::py_last_error()` for details.
```

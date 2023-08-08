From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reticulate: fallback to python3 from nixpkgs
Date: Tue, 08 Aug 2023 17:16:45 +0000
Message-ID: <244612.c1670009640@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612#issuecomment-1670009640
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reticulate does not source its python from PATH in general, the reticulate rendered docs appear to be out of date, but the python resolution notes here seem correct referred against the code: https://github.com/rstudio/reticulate/blob/main/vignettes/versions.Rmd

This patch will pick up the wrong python if the user has conda or virtual envs around (say from working on a shared system or simply having a directory named e.g. venv)

the RETICULATE_PYTHON env var is the highest priority specification location, setting it to an explicit binary would be useful. @kupac found precedent for setting this in the package's `.onLoad` function for sparklyr https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/r-modules/default.nix#L1291-L1299, a similar approach could be done for reticulate.

Because of the automatic derivation generation used by r-modules/default.nix, there's no easy way to override the python version (or point to a `python.withPackages` as I would like to do). It would be nice if we used the sparklyr trick to set `RETICULATE_PYTHON` to `${python3}/bin/python` so that we could

```
nix-shell -p 'rPackages.reticulate.override (_: {python3 = python.withPackages (ps: [ ps.numpy ]);})' 
```

and get a nice controlled python environment by default

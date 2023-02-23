From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.databricks-sql-connector: 2.2.1 -> 2.3.0, python310Packages.python-lz4: 4.3.1 -> 4.3.2
Date: Thu, 23 Feb 2023 12:47:32 +0000
Message-ID: <216884.c1441713416@nixpkgs.nixlore.dev>
In-Reply-To: <216884@nixpkgs.nixlore.dev>
References: <216884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216884#issuecomment-1441713416
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to build locally but getting following build error from `nixpkgs-review` due to `allowAliases = false`. Dependency jaxopt cannot fint scikitlearn input:
```
error: Function called without required argument "scikitlearn" at /home/ha4351/.cache/nixpkgs-review/pr-216884-3/nixpkgs/pkgs/development/python-modules/jaxopt/default.nix:14, did you mean "scikit-learn"?
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --no-allow-import-from-derivation --expr (import /nix/store/lw3ybi7045gpy6qmcdbz7jvlmya52lm0-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmp_lz_lovc; }) failed to run, /tmp/tmp_lz_lovc was stored inspection
https://github.com/NixOS/nixpkgs/pull/216884 failed to build
```
However databricks-sql-connector looks good:
```bash
lib/python3.10/site-packages🔒 took 3s 
❯ cd /nix/store/w3axj17pvnqw8r102qdfshy854h05bqk-python3.10-databricks-sql-connector-2.3.0/lib/python3.10/site-packages/

lib/python3.10/site-packages🔒 
❯ python
Python 3.10.9 (main, Dec  6 2022, 18:44:57) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from databricks import sql
>>> sql
<module 'databricks.sql' from '/nix/store/w3axj17pvnqw8r102qdfshy854h05bqk-python3.10-databricks-sql-connector-2.3.0/lib/python3.10/site-packages/databricks/sql/__init__.py'>
>>> sql.__version__
'2.3.0'

```
Was built on `x86_64-linux`.

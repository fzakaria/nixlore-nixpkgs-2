From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: fix treesitter updates
Date: Sat, 14 Oct 2023 19:59:41 +0000
Message-ID: <260927.c1763164640@nixpkgs.nixlore.dev>
In-Reply-To: <260927@nixpkgs.nixlore.dev>
References: <260927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260927#issuecomment-1763164640
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you might need to use `nix build` with either `--json` or `--print-out-paths`, in addition you can probably use `-f` to save some boilerplate
```
nixpkgs on  master [$] 
❯ nix build --extra-experimental-features nix-command --impure --json --expr '(import <localpkgs> { }).vimPlugins.nvim-treesitter.src' --nix-path localpkgs=/home/gaetan/perso/nix/nixpkgs
[{"drvPath":"/nix/store/xnk8lsp42zr08i74lmn113yjbsk3q3kv-source.drv","outputs":{"out":"/nix/store/fx980df3w03js4ad1y8c3i9rci5j9gxz-source"}}]

nixpkgs on  master [$] 
❯ ls -l /nix/store/fx980df3w03js4ad1y8c3i9rci5j9gxz-source                                                  
Permissions Size User Group Date Modified Name
dr-xr-xr-x     - root root   1 Jan  1970  assets/
dr-xr-xr-x     - root root   1 Jan  1970  autoload/
dr-xr-xr-x     - root root   1 Jan  1970  contrib/
.r--r--r--   13k root root   1 Jan  1970  CONTRIBUTING.md
dr-xr-xr-x     - root root   1 Jan  1970  doc/
.r--r--r--   11k root root   1 Jan  1970  LICENSE
.r--r--r--   17k root root   1 Jan  1970  lockfile.json
dr-xr-xr-x     - root root   1 Jan  1970  lua/
.r--r--r--   206 root root   1 Jan  1970  Makefile
dr-xr-xr-x     - root root   1 Jan  1970  parser/
dr-xr-xr-x     - root root   1 Jan  1970  parser-info/
dr-xr-xr-x     - root root   1 Jan  1970  plugin/
dr-xr-xr-x     - root root   1 Jan  1970  queries/
.r--r--r--   43k root root   1 Jan  1970  README.md
dr-xr-xr-x     - root root   1 Jan  1970  scripts/
dr-xr-xr-x     - root root   1 Jan  1970  tests/
```

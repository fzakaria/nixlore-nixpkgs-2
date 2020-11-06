From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.poetry: 1.1.1 -> 1.1.4
Date: Fri, 06 Nov 2020 05:43:55 +0000
Message-ID: <102994.c722853807@nixpkgs.nixlore.dev>
In-Reply-To: <102994@nixpkgs.nixlore.dev>
References: <102994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102994#issuecomment-722853807
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nixpkgs-review pr 102994                              
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/102994/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 + 8bd28edea86...8f4ed177353 refs/pull/102994/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/austin/.cache/nixpkgs-review/pr-102994/nixpkgs 7eb64f7603d7f97c03e02375a9f4c15602539812
Preparing worktree (detached HEAD 7eb64f7603d)
Updating files: 100% (23103/23103), done.
HEAD is now at 7eb64f7603d solc: 0.6.8 -> 0.7.4
$ nix-env -f /home/austin/.cache/nixpkgs-review/pr-102994/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 8f4ed177353a09e4b4527b730660c40927d6fb85
Updating 7eb64f7603d..8f4ed177353
Fast-forward
 pkgs/development/python-modules/poetry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
$ nix-env -f /home/austin/.cache/nixpkgs-review/pr-102994/nixpkgs -qaP --xml --out-path --show-trace --meta
31 packages updated:
ansible-lint cmake-language-server lexicon python3.7-ansible-lint python3.7-aria2p python3.7-backoff python3.7-goobook python3.7-hypothesis-auto python3.7-myfitnesspal python3.7-perfplot python37Packages.poetry (1.1.1 → 1.1.4) python3.7-pyairvisual python3.7-pysnow python3.7-rich python3.7-tinydb python3.7-wled python3.7-xdg python3.8-ansible-lint python3.8-aria2p python3.8-backoff python3.8-goobook python3.8-hypothesis-auto python3.8-myfitnesspal python3.8-perfplot python38Packages.poetry (1.1.1 → 1.1.4) python3.8-pyairvisual python3.8-pysnow python3.8-rich python3.8-tinydb python3.8-wled python3.8-xdg

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/austin/.cache/nixpkgs-review/pr-102994/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[44 built, 476 copied (1566.0 MiB), 258.1 MiB DL]
https://github.com/NixOS/nixpkgs/pull/102994
30 packages built:
ansible-lint cmake-language-server lexicon python37Packages.ansible-lint python37Packages.aria2p python37Packages.backoff python37Packages.goobook python37Packages.hypothesis-auto python37Packages.myfitnesspal python37Packages.perfplot python37Packages.poetry python37Packages.pyairvisual python37Packages.pysnow python37Packages.rich python37Packages.tinydb python37Packages.wled python37Packages.xdg python38Packages.aria2p python38Packages.backoff python38Packages.goobook python38Packages.hypothesis-auto python38Packages.myfitnesspal python38Packages.perfplot python38Packages.poetry python38Packages.pyairvisual python38Packages.pysnow python38Packages.rich python38Packages.tinydb python38Packages.wled python38Packages.xdg


$ nix-shell /home/austin/.cache/nixpkgs-review/pr-102994/shell.nix
these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/ak3ffs0n7kapwkk6lnww5jzssaizq5cy-bash-interactive-4.4-p23-dev
  /nix/store/rsaqzj41lvllljzkfxkr197rgggmx8i5-bash-interactive-4.4-p23-doc
  /nix/store/y6ldx55rb5vmlr9ld53wqxh457nzcvcx-bash-interactive-4.4-p23-man
  /nix/store/zrifphh20r2f5cqkh6kjpy11691zns85-bash-interactive-4.4-p23-info
copying path '/nix/store/rsaqzj41lvllljzkfxkr197rgggmx8i5-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/zrifphh20r2f5cqkh6kjpy11691zns85-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/ak3ffs0n7kapwkk6lnww5jzssaizq5cy-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/y6ldx55rb5vmlr9ld53wqxh457nzcvcx-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
```

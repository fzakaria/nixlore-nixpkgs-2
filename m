From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.05] tuxedo-keyboard: 3.0.5 -> 3.0.8
Date: Mon, 30 Aug 2021 09:11:50 +0000
Message-ID: <136129.c908179022@nixpkgs.nixlore.dev>
In-Reply-To: <136129@nixpkgs.nixlore.dev>
References: <136129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136129#issuecomment-908179022
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked the build against all kernel versions with nix-review: No regressions.

```
$ nix-review rev -b release-21.05 tuxedo-keyboard-21.05 --build-args '--builders ""'
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs release-21.05:refs/nixpkgs-review/0
$ git worktree add /home/julian/.cache/nixpkgs-review/rev-52269b659ed88e502fd159d2188b173103babdc8-5/nixpkgs 7fc63651a2bcdf4257ec07d4bb572f59264a451b
Preparing worktree (detached HEAD 7fc63651a2b)
Updating files: 100% (26225/26225), done.
HEAD is now at 7fc63651a2b Merge pull request #136067 from NixOS/backport-135946-to-release-21.05
$ nix-env --option system x86_64-linux -f /home/julian/.cache/nixpkgs-review/rev-52269b659ed88e502fd159d2188b173103babdc8-5/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 52269b659ed88e502fd159d2188b173103babdc8
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/julian/.cache/nixpkgs-review/rev-52269b659ed88e502fd159d2188b173103babdc8-5/nixpkgs -qaP --xml --out-path --show-trace --meta
13 packages updated:
linuxPackages_4_14.tuxedo-keyboard (4.14.245-3.0.5 → 4.14.245-3.0.8) linuxPackages_4_19.tuxedo-keyboard (4.19.205-3.0.5 → 4.19.205-3.0.8) linuxPackages.tuxedo-keyboard (5.10.61-3.0.5 → 5.10.61-3.0.8) linuxPackages-libre.tuxedo-keyboard (5.10.61-3.0.5 → 5.10.61-3.0.8) linuxPackages_latest_hardened.tuxedo-keyboard (5.10.61-3.0.5 → 5.10.61-3.0.8) linuxPackages_hardened.tuxedo-keyboard (5.10.61-3.0.5 → 5.10.61-3.0.8) linuxPackages_xanmod.tuxedo-keyboard (5.12.13-3.0.5 → 5.12.13-3.0.8) linuxPackages_lqx.tuxedo-keyboard (5.12.19-3.0.5 → 5.12.19-3.0.8) linuxPackages_zen.tuxedo-keyboard (5.13.13-3.0.5 → 5.13.13-3.0.8) linuxPackages_5_13.tuxedo-keyboard (5.13.13-3.0.5 → 5.13.13-3.0.8) linuxPackages_latest-libre.tuxedo-keyboard (5.13.13-3.0.5 → 5.13.13-3.0.8) linuxPackages_5_4.tuxedo-keyboard (5.4.143-3.0.5 → 5.4.143-3.0.8) linuxPackages_testing_bcachefs.tuxedo-keyboard (5.9.0-2020.11.20-3.0.5 → 5.9.0-2020.11.20-3.0.8)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/julian/.cache/nixpkgs-review/rev-52269b659ed88e502fd159d2188b173103babdc8-5/build.nix --builders 
building '/nix/store/fikwl6s5wfczbiga5r6qwk4g63zp81ly-linux-5.10.61.drv'...
building '/nix/store/8kzgajf4k5l9q68yyf42fy0gddj6y0pm-tuxedo-keyboard-5.10.61-3.0.8.drv'...
building '/nix/store/n7q929k3asm4lixszppwddrc4b36ngwx-review-shell.drv'...
2 packages marked as broken and skipped:
linuxPackages-libre.tuxedo-keyboard linuxPackages_latest-libre.tuxedo-keyboard

10 packages built:
linuxPackages.tuxedo-keyboard linuxPackages_4_14.tuxedo-keyboard linuxPackages_4_19.tuxedo-keyboard linuxPackages_5_13.tuxedo-keyboard linuxPackages_5_4.tuxedo-keyboard linuxPackages_hardened.tuxedo-keyboard linuxPackages_lqx.tuxedo-keyboard linuxPackages_testing_bcachefs.tuxedo-keyboard linuxPackages_xanmod.tuxedo-keyboard linuxPackages_zen.tuxedo-keyboard


```

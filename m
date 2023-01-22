From: "budimanjojo" <budimanjojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots_0_16: 0.16.0 -> 0.16.1
Date: Sun, 22 Jan 2023 15:00:51 +0000
Message-ID: <212110.c1399512816@nixpkgs.nixlore.dev>
In-Reply-To: <212110@nixpkgs.nixlore.dev>
References: <212110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212110#issuecomment-1399512816
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it takes so long to clone the repo locally and do the test. I have the same result:
```
this path will be fetched (0.03 MiB download, 0.13 MiB unpacked):
  /nix/store/yfxddhxprdld16lbirk71j3b9ny240vw-nixpkgs-review-2.6.4
copying path '/nix/store/yfxddhxprdld16lbirk71j3b9ny240vw-nixpkgs-review-2.6.4' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
 * [new branch]              master     -> refs/nixpkgs-review/0
$ git worktree add /home/budiman/.cache/nixpkgs-review/rev-2446b2d24deb7f1417848eefdd8d035b1d230b7b/nixpkgs c24fb332623e5d5fffc550379da43de8c01f5229
Preparing worktree (detached HEAD c24fb332623)
Updating files: 100% (33335/33335), done.
HEAD is now at c24fb332623 Merge pull request #211521 from r-ryantm/auto-update/kubeseal
$ nix-env --option system x86_64-linux -f /home/budiman/.cache/nixpkgs-review/rev-2446b2d24deb7f1417848eefdd8d035b1d230b7b/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 2446b2d24deb7f1417848eefdd8d035b1d230b7b
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/budiman/.cache/nixpkgs-review/rev-2446b2d24deb7f1417848eefdd8d035b1d230b7b/nixpkgs -qaP --xml --out-path --show-trace --meta
derivation 'systemd-252.4' has invalid meta attribute 'badPlatforms'
derivation 'systemd-minimal-252.4' has invalid meta attribute 'badPlatforms'
derivation 'systemd-stage-1-252.4' has invalid meta attribute 'badPlatforms'
derivation 'systemd-stage-1-network-252.4' has invalid meta attribute 'badPlatforms'
10 packages updated:
grimshot labwc nwg-panel river rivercarro sway sway-unwrapped waybar wlprop-unstable wlroots_0_16 (0.16.0 → 0.16.1)
                                                                                                                                                                                                                                         
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/budiman/.cache/nixpkgs-review/rev-2446b2d24deb7f1417848eefdd8d035b1d230b7b/build.nix
error: builder for '/nix/store/z0v185bmk3ljbin3i289gf4ynac1jj9l-python3.10-dasbus-1.7.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/build/dasbus-1.7/tests/lib_dbus.py", line 194, in _run_test
       >     self.assertEqual(client.exitcode, 0, msg)
       > AssertionError: 1 != 0 : _call_hello_sync has finished with 1
       >
       > ----------------------------------------------------------------------
       > Ran 232 tests in 683.199s
       >
       > FAILED (failures=4)
       > Test failed: <unittest.runner.TextTestResult run=232 errors=0 failures=4>
       > error: Test failed: <unittest.runner.TextTestResult run=232 errors=0 failures=4>
       For full logs, run 'nix log /nix/store/z0v185bmk3ljbin3i289gf4ynac1jj9l-python3.10-dasbus-1.7.drv'.
error: 1 dependencies of derivation '/nix/store/q2az7chakh2hz64h9ixm4k9dba772vzn-nwg-panel-0.7.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ih2x9sqvvlykm3yb7akbpca1ihd1kn2g-review-shell.drv' failed to build
1 package failed to build:
nwg-panel
                                                                                                                                                                                                                                         
9 packages built:
labwc river rivercarro sway sway-contrib.grimshot sway-unwrapped waybar wlprop wlroots_0_16
                                                                                                                                                                                                                                         
$ nix-shell /home/budiman/.cache/nixpkgs-review/rev-2446b2d24deb7f1417848eefdd8d035b1d230b7b/shell.nix
this path will be fetched (0.06 MiB download, 0.31 MiB unpacked):
  /nix/store/1f1k3nl1v1qwv6jh9bawyr1f7m4wj1a8-bash-interactive-5.2-p15-dev
copying path '/nix/store/1f1k3nl1v1qwv6jh9bawyr1f7m4wj1a8-bash-interactive-5.2-p15-dev' from 'https://cache.nixos.org'...
                                                                                                                                                                                                                                         
[nix-shell:~/.cache/nixpkgs-review/rev-2446b2d24deb7f1417848eefdd8d035b1d230b7b]$
```

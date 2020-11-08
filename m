From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Sun, 08 Nov 2020 02:50:35 +0000
Message-ID: <96456.c723523047@nixpkgs.nixlore.dev>
In-Reply-To: <96456@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#issuecomment-723523047
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixpkgs-review` has 3 failures. I think all are due to `nix-prefetch-github` failing to build.

```
$ nixpkgs-review pr 96456
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/96456/head:refs/nixpkgs-review/1
$ git worktree add /home/lulu/.cache/nixpkgs-review/pr-96456/nixpkgs c2715f436d3c5473ac98967bf6ea5a0197b430c0
Preparing worktree (detached HEAD c2715f436d3)
Updating files: 100% (23129/23129), done.
HEAD is now at c2715f436d3 Merge pull request #98174 from thiagokokada/fix-dart2native
$ git merge --no-commit 2743e515a5a77249c382deb950094dda97f04d14
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/lulu/.cache/nixpkgs-review/pr-96456/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/18dzjq76p5hrmskj8746k6cizbdwcw1y-python3.7-nix-prefetch-github-4.0.drv' failed with exit code 1; last 10 log lines:
  nix_prefetch_github/templates.py                      6      6     0%
  nix_prefetch_github/version.py                        4      4     0%
  ---------------------------------------------------------------------
  TOTAL                                               409    409     0%
  Coverage HTML written to dir coverage/html
  
  =========================== short test summary info ============================
  FAILED build/lib/nix_prefetch_github/effect.py::BLACK
  FAILED nix_prefetch_github/effect.py::BLACK
  ======================== 2 failed, 72 passed in 10.36s =========================
builder for '/nix/store/k70rqza71w1saf5hkz8zzhwyvwpi5vwx-python3.8-nix-prefetch-github-4.0.drv' failed with exit code 1; last 10 log lines:
  nix_prefetch_github/templates.py                      6      6     0%
  nix_prefetch_github/version.py                        4      4     0%
  ---------------------------------------------------------------------
  TOTAL                                               443    443     0%
  Coverage HTML written to dir coverage/html
  
  =========================== short test summary info ============================
  FAILED build/lib/nix_prefetch_github/effect.py::BLACK
  FAILED nix_prefetch_github/effect.py::BLACK
  ======================== 2 failed, 72 passed in 10.46s =========================
cannot build derivation '/nix/store/pk42nc6ia1nn5p195gkg7z1dzxl2ll7d-pypi2nix-2.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/91bwl96cbyczz3p50jhvlv8ixvcfspm7-env.drv': 3 dependencies couldn't be built
[1 built (2 failed)]
error: build of '/nix/store/91bwl96cbyczz3p50jhvlv8ixvcfspm7-env.drv' failed
2 packages marked as broken and skipped:
bareos pepper

1 package blacklisted:
tests.nixos-functions.nixosTest-test

3 packages failed to build:
nix-prefetch-github pypi2nix python37Packages.nix-prefetch-github

https://github.com/NixOS/nixpkgs/pull/96456
60 packages built:
black black-macchiato ceph ceph-client errbot fava flexget libceph mnemosyne noto-fonts-emoji python37Packages.WSME python37Packages.backports_functools_lru_cache python37Packages.black python37Packages.black-macchiato python37Packages.cheroot python37Packages.cherrypy python37Packages.graphql-server-core python37Packages.irc python37Packages.jaraco_collections python37Packages.jaraco_functools python37Packages.jaraco_logging python37Packages.jaraco_text python37Packages.nototools python37Packages.papermill python37Packages.portend python37Packages.pyalgotrade python37Packages.pyls-black python37Packages.pytest-black python37Packages.slackclient python37Packages.stumpy python37Packages.tempora python37Packages.uarray python37Packages.ws4py python37Packages.zerobin python38Packages.WSME python38Packages.backports_functools_lru_cache python38Packages.cheroot python38Packages.cherrypy python38Packages.graphql-server-core python38Packages.irc python38Packages.jaraco_collections python38Packages.jaraco_functools python38Packages.jaraco_logging python38Packages.jaraco_text python38Packages.nototools python38Packages.papermill python38Packages.portend python38Packages.pyalgotrade python38Packages.pyls-black python38Packages.pytest-black python38Packages.slackclient python38Packages.stumpy python38Packages.tempora python38Packages.uarray python38Packages.ws4py python38Packages.zerobin sabnzbd sambaFull tribler twitter-color-emoji
```

The build of `nix-prefetch-github` fails because the new version of `black` causes a few changes in formatting and there's a test to check that the code is formatted with `black`. Would it be reasonable to disable this test in `nixpkgs`?

```
=================================== FAILURES ===================================
______________________________ Black format check ______________________________
--- /build/nix-prefetch-github-4.0/build/lib/nix_prefetch_github/effect.py      2020-09-12 11:45:50 +0000
+++ /build/nix-prefetch-github-4.0/build/lib/nix_prefetch_github/effect.py      2020-11-08 03:48:55.101857 +0000
@@ -98,11 +98,14 @@
                 message=f"Remote '{intent.remote}' is not a link to a github repository"
             )
         )
     owner = match.group(2)
     name = match.group(3)
-    return GithubRepository(name=name, owner=owner,)
+    return GithubRepository(
+        name=name,
+        owner=owner,
+    )


 @do
 def detect_revision(intent):
     returncode, stdout = yield Effect(
@@ -213,11 +216,12 @@

 @do
 def check_git_repo_is_dirty_performer(intent):
     returncode, _ = yield Effect(
         ExecuteCommand(
-            command=["git", "diff", "HEAD", "--quiet"], cwd=intent.directory,
+            command=["git", "diff", "HEAD", "--quiet"],
+            cwd=intent.directory,
         )
     )
     if returncode == 128:
         raise Exception(
             f"Repository at {intent.directory} does not contain any commits"

```

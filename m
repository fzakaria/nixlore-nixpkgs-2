From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] chore: add mass rebuild tempalte courtesy of @Ma27
Date: Wed, 08 Jul 2020 03:07:17 +0000
Message-ID: <92676.patch.0096f10f0211@nixpkgs.nixlore.dev>
In-Reply-To: <92676@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676/commits/0096f10f0211115d6b918629ec04a79449a3142c
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../core_package_update.md                    | 28 ++++++++
 .../leaf_package_update.md                    | 65 +++++++++++++++++++
 .../PULL_REQUEST_TEMPLATE/package_update.md   | 59 -----------------
 3 files changed, 93 insertions(+), 59 deletions(-)
 create mode 100644 .github/PULL_REQUEST_TEMPLATE/core_package_update.md
 create mode 100644 .github/PULL_REQUEST_TEMPLATE/leaf_package_update.md
 delete mode 100644 .github/PULL_REQUEST_TEMPLATE/package_update.md

diff --git a/.github/PULL_REQUEST_TEMPLATE/core_package_update.md b/.github/PULL_REQUEST_TEMPLATE/core_package_update.md
new file mode 100644
index 000000000000..3bc3b9c00b32
--- /dev/null
+++ b/.github/PULL_REQUEST_TEMPLATE/core_package_update.md
@@ -0,0 +1,28 @@
+<!--
+This template is for "core" or "near core" package updates which triggers
+mass rebuilds. Please follow RFC-0026 about the staging workflow.
+
+https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md
+-->
+
+##### Motivation for this _core_ / _near core_ package update
+
+
+##### General review
+
+- [ ] package name fits guidelines
+- [ ] package version fits guidelines
+- [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
+- [ ] referenced the corresponding hydra jobset (if any): ...
+- [ ] tested architectures: ...
+
+##### Documentation (if applicable)
+
+- [ ] updated documentation
+- [ ] introduced no ortographical errors
+
+##### Possible improvements
+
+##### Comments
+
+
diff --git a/.github/PULL_REQUEST_TEMPLATE/leaf_package_update.md b/.github/PULL_REQUEST_TEMPLATE/leaf_package_update.md
new file mode 100644
index 000000000000..9382cdad5d9d
--- /dev/null
+++ b/.github/PULL_REQUEST_TEMPLATE/leaf_package_update.md
@@ -0,0 +1,65 @@
+<!--
+This project's monthly turnover might well be beyond 1500 PRs. Since we are community driven,
+let's do tit for tat: submitters are kindly asked to pick an open pull request for review.
+
+Start with packages updates. They are relatively simple.
+Since you'll be required to do those very steps below, it'll be easy.
+
+Marvin needs_reviewer: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_reviewer+
+Marvin needs_merger:   https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_merger+
+Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download/1/nixpkgs/manual.html#chap-reviewing-contributions
+-->
+
+##### Motivation for this _leaf_ / _near leaf_ package update
+<!-- 
+"leaf" or "near leaf" packages have a relatively low (or zero) number of packages that
+depend on it. The below workflow only performs sufficiently on such packages.
+
+For "core" or "near core" packages, use the alternative PR template.
+-->
+
+
+##### General review
+
+- [ ] package name fits guidelines
+- [ ] package version fits guidelines
+- [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
+
+##### Package build
+<!-- Tip: pipe those commands through bash directly from your editor -->
+
+```
+uname -srm
+---
+nix-shell -p lsb-release --run "lsb_release -a" 2> /dev/null
+```
+
+<details>
+<summary>Logs from <code>nixpkgs-review rev HEAD</code></summary>
+
+```
+nixpkgs-review rev HEAD
+
+```
+</details>
+
+<!--
+substitute this command by it's own output when run within the nipkgs-review shell
+-->
+cat ./report.md
+
+<!--
+substitute this command by it's own output when run within the nipkgs-review shell
+and test "not ok" binaries manually
+-->
+for cmd in $(ls ./results/**/**/**); do if $($cmd --help > /dev/null); then echo "- [x] \`$cmd --help\`: ok"; else "- [ ] \`$cmd --help\`: not ok -- tested otherwise"; fi; done
+
+##### Documentation (if applicable)
+
+- [ ] updated documentation
+- [ ] introduced no ortographical errors
+
+##### Possible improvements
+
+##### Comments
+
diff --git a/.github/PULL_REQUEST_TEMPLATE/package_update.md b/.github/PULL_REQUEST_TEMPLATE/package_update.md
deleted file mode 100644
index 2b19fdc9eae9..000000000000
--- a/.github/PULL_REQUEST_TEMPLATE/package_update.md
+++ /dev/null
@@ -1,59 +0,0 @@
-<!--
-This project's monthly turnover might well be beyond 1500 PRs. Since we are community driven,
-let's do tit for tat: submitters are kindly asked to pick an open pull request for review.
-
-Start with packages updates. They are relatively simple.
-Since you'll be required to do those very steps below, it'll be easy.
-
-Marvin needs_reviewer: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_reviewer+
-Marvin needs_merger:   https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_merger+
-Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download/1/nixpkgs/manual.html#chap-reviewing-contributions
--->
-
-##### Motivation for this change
-
-
-##### General review
-
-- [ ] package name fits guidelines
-- [ ] package version fits guidelines
-- [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
-
-##### Package build
-<!-- Tip: pipe those commands through bash directly from your editor -->
-
-```
-uname -srm
----
-nix-shell -p lsb-release --run "lsb_release -a" 2> /dev/null
-```
-
-<details>
-<summary>Logs from <code>nixpkgs-review rev HEAD</code></summary>
-
-```
-nixpkgs-review rev HEAD
-
-```
-</details>
-
-<!--
-substitute this command by it's own output when run within the nipkgs-review shell
--->
-cat ./report.md
-
-<!--
-substitute this command by it's own output when run within the nipkgs-review shell
-and test "not ok" binaries manually
--->
-for cmd in $(ls ./results/**/**/**); do if $($cmd --help > /dev/null); then echo "- [x] \`$cmd --help\`: ok"; else "- [ ] \`$cmd --help\`: not ok -- tested otherwise"; fi; done
-
-##### Documentation (if applicable)
-
-- [ ] updated documentation
-- [ ] introduced no ortographical errors
-
-##### Possible improvements
-
-##### Comments
-

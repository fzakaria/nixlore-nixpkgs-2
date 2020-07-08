From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] chore: add typed pr templates
Date: Wed, 08 Jul 2020 03:07:13 +0000
Message-ID: <92676.patch.01b73d5c0bfa@nixpkgs.nixlore.dev>
In-Reply-To: <92676@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676/commits/01b73d5c0bfa66e13cc67995d25ff6efba57bab5
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../PULL_REQUEST_TEMPLATE/module_update.md    | 64 +++++++++++++++++
 .github/PULL_REQUEST_TEMPLATE/new_module.md   | 65 ++++++++++++++++++
 .github/PULL_REQUEST_TEMPLATE/new_package.md  | 68 +++++++++++++++++++
 .../PULL_REQUEST_TEMPLATE/package_update.md   | 59 ++++++++++++++++
 4 files changed, 256 insertions(+)
 create mode 100644 .github/PULL_REQUEST_TEMPLATE/module_update.md
 create mode 100644 .github/PULL_REQUEST_TEMPLATE/new_module.md
 create mode 100644 .github/PULL_REQUEST_TEMPLATE/new_package.md
 create mode 100644 .github/PULL_REQUEST_TEMPLATE/package_update.md

diff --git a/.github/PULL_REQUEST_TEMPLATE/module_update.md b/.github/PULL_REQUEST_TEMPLATE/module_update.md
new file mode 100644
index 000000000000..c2a6eb8689f5
--- /dev/null
+++ b/.github/PULL_REQUEST_TEMPLATE/module_update.md
@@ -0,0 +1,64 @@
+<!--
+This project's monthly turnover might well be beyond 1500 PRs. Since we are community driven,
+let's do tit for tat: submitters are kindly ask to pick an open pull request for review.
+
+Start with packages updates. They are relatively simple.
+Since you'll be required to do those very steps below, it'll be easy.
+
+Marvin needs_reviewer: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_reviewer+
+Marvin needs_merger:   https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_merger+
+Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download/1/nixpkgs/manual.html#chap-reviewing-contributions
+-->
+
+##### Motivation for this change
+
+
+##### General review
+
+- [ ] changes are backward compatible
+- [ ] removed options are declared with `mkRemovedOptionModule`
+- [ ] changes that are not backward compatible are documented in release notes
+- [ ] module tests succeed on ARCHITECTURE
+- [ ] options types are appropriate
+- [ ] options description is set
+- [ ] options example is provided
+- [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
+
+##### Package build
+<!-- Tipp: pipe those commands through bash directly from your editor -->
+
+```
+uname -srm
+---
+lsb_release -a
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
+##### Documentation (if aplicable)
+
+- [ ] updated documentation
+- [ ] introduced no ortographical errors
+
+##### Possible improvements
+
+##### Comments
+
diff --git a/.github/PULL_REQUEST_TEMPLATE/new_module.md b/.github/PULL_REQUEST_TEMPLATE/new_module.md
new file mode 100644
index 000000000000..4d7e915020d6
--- /dev/null
+++ b/.github/PULL_REQUEST_TEMPLATE/new_module.md
@@ -0,0 +1,65 @@
+<!--
+This project's monthly turnover might well be beyond 1500 PRs. Since we are community driven,
+let's do tit for tat: submitters are kindly ask to pick an open pull request for review.
+
+Start with packages updates. They are relatively simple.
+Since you'll be required to do those very steps below, it'll be easy.
+
+Marvin needs_reviewer: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_reviewer+
+Marvin needs_merger:   https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_merger+
+Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download/1/nixpkgs/manual.html#chap-reviewing-contributions
+-->
+
+##### Motivation for this change
+
+
+##### General review
+
+- [ ] module path fits the guidelines
+- [ ] module tests succeed on ARCHITECTURE
+- [ ] options have appropriate types
+- [ ] options have default
+- [ ] options have example
+- [ ] options have descriptions
+- [ ] No unneeded package is added to environment.systemPackages
+- [ ] meta.maintainers is set
+- [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
+
+##### Package build
+<!-- Tipp: pipe those commands through bash directly from your editor -->
+
+```
+uname -srm
+---
+lsb_release -a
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
+##### Documentation
+
+- [ ] module documentation is declared in meta.doc
+- [ ] introduced no ortographical errors
+
+##### Possible improvements
+
+##### Comments
+
diff --git a/.github/PULL_REQUEST_TEMPLATE/new_package.md b/.github/PULL_REQUEST_TEMPLATE/new_package.md
new file mode 100644
index 000000000000..cce935cd96bc
--- /dev/null
+++ b/.github/PULL_REQUEST_TEMPLATE/new_package.md
@@ -0,0 +1,68 @@
+<!--
+This project's monthly turnover might well be beyond 1500 PRs. Since we are community driven,
+let's do tit for tat: submitters are kindly ask to pick an open pull request for review.
+
+Start with packages updates. They are relatively simple.
+Since you'll be required to do those very steps below, it'll be easy.
+
+Marvin needs_reviewer: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_reviewer+
+Marvin needs_merger:   https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_merger+
+Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download/1/nixpkgs/manual.html#chap-reviewing-contributions
+-->
+
+##### Motivation for this change
+
+
+##### General review
+
+- [ ] package name fits guidelines
+- [ ] package path fits guidelines
+- [ ] package version fits guidelines
+- [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
+- [ ] `meta.description` is set and fits guidelines
+- [ ] `meta.license` fits upstream license
+- [ ] `meta.platforms` is set
+- [ ] `meta.maintainers` is set
+- [ ] build time only dependencies are declared in `nativeBuildInputs`
+- [ ] source is fetched using the appropriate function
+- [ ] phases are respected
+- [ ] patches that are remotely available are fetched with `fetchpatch`
+
+##### Package build
+<!-- Tipp: pipe those commands through bash directly from your editor -->
+
+```
+uname -srm
+---
+lsb_release -a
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
+for cmd in $(ls ./results/**/**/**); do if $($cmd --help > /dev/null); then echo "- [x] \`$cmd --help\`: ok"; else "- [ ] \`$cmd --help\`: not ok -- tested otherwise"; fi; done##### Package build
+
+##### Documentation (if aplicable)
+
+- [ ] updated documentation
+- [ ] introduced no ortographical errors
+
+##### Possible improvements
+
+##### Comments
+
diff --git a/.github/PULL_REQUEST_TEMPLATE/package_update.md b/.github/PULL_REQUEST_TEMPLATE/package_update.md
new file mode 100644
index 000000000000..02ad57d59c33
--- /dev/null
+++ b/.github/PULL_REQUEST_TEMPLATE/package_update.md
@@ -0,0 +1,59 @@
+<!--
+This project's monthly turnover might well be beyond 1500 PRs. Since we are community driven,
+let's do tit for tat: submitters are kindly ask to pick an open pull request for review.
+
+Start with packages updates. They are relatively simple.
+Since you'll be required to do those very steps below, it'll be easy.
+
+Marvin needs_reviewer: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_reviewer+
+Marvin needs_merger:   https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+label%3Aneeds_merger+
+Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/download/1/nixpkgs/manual.html#chap-reviewing-contributions
+-->
+
+##### Motivation for this change
+
+
+##### General review
+
+- [ ] package name fits guidelines
+- [ ] package version fits guidelines
+- [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
+
+##### Package build
+<!-- Tipp: pipe those commands through bash directly from your editor -->
+
+```
+uname -srm
+---
+lsb_release -a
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
+##### Documentation (if aplicable)
+
+- [ ] updated documentation
+- [ ] introduced no ortographical errors
+
+##### Possible improvements
+
+##### Comments
+

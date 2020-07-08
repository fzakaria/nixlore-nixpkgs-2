From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] chore: incorporate @ma27 feedback
Date: Wed, 08 Jul 2020 03:07:14 +0000
Message-ID: <92676.patch.7ece41f451e3@nixpkgs.nixlore.dev>
In-Reply-To: <92676@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676/commits/7ece41f451e3e336910c5569e866518010cf6ccd
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/PULL_REQUEST_TEMPLATE/module_update.md  | 8 ++++----
 .github/PULL_REQUEST_TEMPLATE/new_module.md     | 6 +++---
 .github/PULL_REQUEST_TEMPLATE/new_package.md    | 6 +++---
 .github/PULL_REQUEST_TEMPLATE/package_update.md | 6 +++---
 4 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE/module_update.md b/.github/PULL_REQUEST_TEMPLATE/module_update.md
index c2a6eb8689f5..20f830ee63e1 100644
--- a/.github/PULL_REQUEST_TEMPLATE/module_update.md
+++ b/.github/PULL_REQUEST_TEMPLATE/module_update.md
@@ -18,19 +18,19 @@ Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/d
 - [ ] changes are backward compatible
 - [ ] removed options are declared with `mkRemovedOptionModule`
 - [ ] changes that are not backward compatible are documented in release notes
-- [ ] module tests succeed on ARCHITECTURE
+- [ ] module tests succeed
 - [ ] options types are appropriate
 - [ ] options description is set
 - [ ] options example is provided
 - [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
 
 ##### Package build
-<!-- Tipp: pipe those commands through bash directly from your editor -->
+<!-- Tip: pipe those commands through bash directly from your editor -->
 
 ```
 uname -srm
 ---
-lsb_release -a
+nix-shell -p lsb-release --run "lsb_release -a" 2> /dev/null
 ```
 
 <details>
@@ -53,7 +53,7 @@ and test "not ok" binaries manually
 -->
 for cmd in $(ls ./results/**/**/**); do if $($cmd --help > /dev/null); then echo "- [x] \`$cmd --help\`: ok"; else "- [ ] \`$cmd --help\`: not ok -- tested otherwise"; fi; done
 
-##### Documentation (if aplicable)
+##### Documentation (if applicable)
 
 - [ ] updated documentation
 - [ ] introduced no ortographical errors
diff --git a/.github/PULL_REQUEST_TEMPLATE/new_module.md b/.github/PULL_REQUEST_TEMPLATE/new_module.md
index 4d7e915020d6..b7a972116728 100644
--- a/.github/PULL_REQUEST_TEMPLATE/new_module.md
+++ b/.github/PULL_REQUEST_TEMPLATE/new_module.md
@@ -16,7 +16,7 @@ Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/d
 ##### General review
 
 - [ ] module path fits the guidelines
-- [ ] module tests succeed on ARCHITECTURE
+- [ ] module tests succeed
 - [ ] options have appropriate types
 - [ ] options have default
 - [ ] options have example
@@ -26,12 +26,12 @@ Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/d
 - [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
 
 ##### Package build
-<!-- Tipp: pipe those commands through bash directly from your editor -->
+<!-- Tip: pipe those commands through bash directly from your editor -->
 
 ```
 uname -srm
 ---
-lsb_release -a
+nix-shell -p lsb-release --run "lsb_release -a" 2> /dev/null
 ```
 
 <details>
diff --git a/.github/PULL_REQUEST_TEMPLATE/new_package.md b/.github/PULL_REQUEST_TEMPLATE/new_package.md
index cce935cd96bc..32148e3134aa 100644
--- a/.github/PULL_REQUEST_TEMPLATE/new_package.md
+++ b/.github/PULL_REQUEST_TEMPLATE/new_package.md
@@ -29,12 +29,12 @@ Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/d
 - [ ] patches that are remotely available are fetched with `fetchpatch`
 
 ##### Package build
-<!-- Tipp: pipe those commands through bash directly from your editor -->
+<!-- Tip: pipe those commands through bash directly from your editor -->
 
 ```
 uname -srm
 ---
-lsb_release -a
+nix-shell -p lsb-release --run "lsb_release -a" 2> /dev/null
 ```
 
 <details>
@@ -57,7 +57,7 @@ and test "not ok" binaries manually
 -->
 for cmd in $(ls ./results/**/**/**); do if $($cmd --help > /dev/null); then echo "- [x] \`$cmd --help\`: ok"; else "- [ ] \`$cmd --help\`: not ok -- tested otherwise"; fi; done##### Package build
 
-##### Documentation (if aplicable)
+##### Documentation (if applicable)
 
 - [ ] updated documentation
 - [ ] introduced no ortographical errors
diff --git a/.github/PULL_REQUEST_TEMPLATE/package_update.md b/.github/PULL_REQUEST_TEMPLATE/package_update.md
index 02ad57d59c33..46a335039aea 100644
--- a/.github/PULL_REQUEST_TEMPLATE/package_update.md
+++ b/.github/PULL_REQUEST_TEMPLATE/package_update.md
@@ -20,12 +20,12 @@ Reviewing guidelines:  https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/d
 - [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
 
 ##### Package build
-<!-- Tipp: pipe those commands through bash directly from your editor -->
+<!-- Tip: pipe those commands through bash directly from your editor -->
 
 ```
 uname -srm
 ---
-lsb_release -a
+nix-shell -p lsb-release --run "lsb_release -a" 2> /dev/null
 ```
 
 <details>
@@ -48,7 +48,7 @@ and test "not ok" binaries manually
 -->
 for cmd in $(ls ./results/**/**/**); do if $($cmd --help > /dev/null); then echo "- [x] \`$cmd --help\`: ok"; else "- [ ] \`$cmd --help\`: not ok -- tested otherwise"; fi; done
 
-##### Documentation (if aplicable)
+##### Documentation (if applicable)
 
 - [ ] updated documentation
 - [ ] introduced no ortographical errors

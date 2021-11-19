From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] bintools-wrapper: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:40 +0000
Message-ID: <146601.patch.f8eddac948bc@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/f8eddac948bc1bbc401a055257055828faa563c8
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh | 1 +
 pkgs/build-support/bintools-wrapper/add-flags.sh                 | 1 +
 pkgs/build-support/bintools-wrapper/add-hardening.sh             | 1 +
 pkgs/build-support/bintools-wrapper/setup-hook.sh                | 1 +
 4 files changed, 4 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh b/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh
index 75d9484846a8..624c9949b7c0 100644
--- a/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh
+++ b/pkgs/build-support/bintools-wrapper/add-darwin-ldflags-before.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Unconditionally adding in platform version flags will result in warnings that
 # will be treated as errors by some packages. Add any missing flags here.
 
diff --git a/pkgs/build-support/bintools-wrapper/add-flags.sh b/pkgs/build-support/bintools-wrapper/add-flags.sh
index 3b94daba65d7..94ac1b66bf79 100644
--- a/pkgs/build-support/bintools-wrapper/add-flags.sh
+++ b/pkgs/build-support/bintools-wrapper/add-flags.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # See cc-wrapper for comments.
 var_templates_list=(
     NIX_IGNORE_LD_THROUGH_GCC
diff --git a/pkgs/build-support/bintools-wrapper/add-hardening.sh b/pkgs/build-support/bintools-wrapper/add-hardening.sh
index 6ce4faf1720b..00b4761e8aa3 100644
--- a/pkgs/build-support/bintools-wrapper/add-hardening.sh
+++ b/pkgs/build-support/bintools-wrapper/add-hardening.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 declare -a hardeningLDFlags=()
 
 declare -A hardeningEnableMap=()
diff --git a/pkgs/build-support/bintools-wrapper/setup-hook.sh b/pkgs/build-support/bintools-wrapper/setup-hook.sh
index 1d67e65baf20..8967b8cef463 100644
--- a/pkgs/build-support/bintools-wrapper/setup-hook.sh
+++ b/pkgs/build-support/bintools-wrapper/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Binutils Wrapper hygiene
 #
 # See comments in cc-wrapper's setup hook. This works exactly the same way.

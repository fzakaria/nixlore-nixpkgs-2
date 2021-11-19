From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] cc-wrapper: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:41 +0000
Message-ID: <146601.patch.16d1ad6a115d@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/16d1ad6a115d9fd0a458e8893c15ff254fabed7a
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/build-support/cc-wrapper/add-flags.sh     | 1 +
 pkgs/build-support/cc-wrapper/add-hardening.sh | 2 ++
 pkgs/build-support/cc-wrapper/fortran-hook.sh  | 1 +
 pkgs/build-support/cc-wrapper/setup-hook.sh    | 1 +
 4 files changed, 5 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index 4b9f71af4eab..4d21c21ae9b1 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # N.B. It may be a surprise that the derivation-specific variables are exported,
 # since this is just sourced by the wrapped binaries---the end consumers. This
 # is because one wrapper binary may invoke another (e.g. cc invoking ld). In
diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index 98369ff82076..ee93332ba8e3 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 declare -a hardeningCFlagsAfter=()
 declare -a hardeningCFlagsBefore=()
 
diff --git a/pkgs/build-support/cc-wrapper/fortran-hook.sh b/pkgs/build-support/cc-wrapper/fortran-hook.sh
index 02da7fd0dc34..a21d6cef49ff 100644
--- a/pkgs/build-support/cc-wrapper/fortran-hook.sh
+++ b/pkgs/build-support/cc-wrapper/fortran-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 getTargetRole
 getTargetRoleWrapper
 
diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index 1c8b26061b03..9a451e2ffd88 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # CC Wrapper hygiene
 #
 # For at least cross compilation, we need to depend on multiple cc-wrappers at

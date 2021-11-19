From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] cygwin: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:26 +0000
Message-ID: <146601.patch.7a6e03fc8d9e@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/7a6e03fc8d9e980dfd82406a33ced8d46cb4b296
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/stdenv/cygwin/all-buildinputs-as-runtimedep.sh | 1 +
 pkgs/stdenv/cygwin/rebase-i686.sh                   | 1 +
 pkgs/stdenv/cygwin/rebase-x86_64.sh                 | 1 +
 pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh        | 1 +
 4 files changed, 4 insertions(+)

diff --git a/pkgs/stdenv/cygwin/all-buildinputs-as-runtimedep.sh b/pkgs/stdenv/cygwin/all-buildinputs-as-runtimedep.sh
index 7cb6a58f180b..9c9b4f95333c 100644
--- a/pkgs/stdenv/cygwin/all-buildinputs-as-runtimedep.sh
+++ b/pkgs/stdenv/cygwin/all-buildinputs-as-runtimedep.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # On cygwin, automatic runtime dependency detection does not work
 # because the binaries do not contain absolute references to store
 # locations (yet)
diff --git a/pkgs/stdenv/cygwin/rebase-i686.sh b/pkgs/stdenv/cygwin/rebase-i686.sh
index 6b8ec441ca7f..a213ccf476a7 100644
--- a/pkgs/stdenv/cygwin/rebase-i686.sh
+++ b/pkgs/stdenv/cygwin/rebase-i686.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 fixupOutputHooks+=(_cygwinFixAutoImageBase)
 
 _cygwinFixAutoImageBase() {
diff --git a/pkgs/stdenv/cygwin/rebase-x86_64.sh b/pkgs/stdenv/cygwin/rebase-x86_64.sh
index 6dccdc40c722..87c7db282198 100644
--- a/pkgs/stdenv/cygwin/rebase-x86_64.sh
+++ b/pkgs/stdenv/cygwin/rebase-x86_64.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 fixupOutputHooks+=(_cygwinFixAutoImageBase)
 
 _cygwinFixAutoImageBase() {
diff --git a/pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh b/pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh
index d0da8c1b65c2..71290cd50972 100644
--- a/pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh
+++ b/pkgs/stdenv/cygwin/wrap-exes-to-find-dlls.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 postFixupHooks+=(_cygwinWrapExesToFindDlls)
 
 _cygwinWrapExesToFindDlls() {

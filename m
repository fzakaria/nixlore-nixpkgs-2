From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gccgo: wrap go binary
Date: Sun, 25 Dec 2022 11:30:47 +0000
Message-ID: <207670.patch.be8105035f9c@nixpkgs.nixlore.dev>
In-Reply-To: <207670@nixpkgs.nixlore.dev>
References: <207670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207670/commits/be8105035f9c7deb5ec6be7b56350a0e9da9fbea
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix   |  1 +
 pkgs/build-support/cc-wrapper/go-wrapper.sh | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/build-support/cc-wrapper/go-wrapper.sh

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index a59505d08258..48e4acbf3e8b 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -264,6 +264,7 @@ stdenv.mkDerivation {
 
     + optionalString cc.langGo or false ''
       wrap ${targetPrefix}gccgo $wrapper $ccPath/${targetPrefix}gccgo
+      wrap ${targetPrefix}go ${./go-wrapper.sh} $ccPath/${targetPrefix}go
     '';
 
   strictDeps = true;
diff --git a/pkgs/build-support/cc-wrapper/go-wrapper.sh b/pkgs/build-support/cc-wrapper/go-wrapper.sh
new file mode 100644
index 000000000000..5dfc5d2b73fc
--- /dev/null
+++ b/pkgs/build-support/cc-wrapper/go-wrapper.sh
@@ -0,0 +1,11 @@
+#! @shell@
+set -eu -o pipefail +o posix
+shopt -s nullglob
+
+if (( "${NIX_DEBUG:-0}" >= 7 )); then
+    set -x
+fi
+
+export GCCGO="@out@/bin/gccgo"
+
+exec @prog@ "$@"

From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coreboot-toolchain: Use nix-update
Date: Mon, 13 Sep 2021 23:12:44 +0000
Message-ID: <137702.patch.c33ed4d7448f@nixpkgs.nixlore.dev>
In-Reply-To: <137702@nixpkgs.nixlore.dev>
References: <137702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137702/commits/c33ed4d7448f43d463e4e2ae7464b07da1160aa8
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scripts were taken from https://git.petabyte.dev/petabyteboy/corenix.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../misc/coreboot-toolchain/update-shell.nix  |  5 +++
 .../tools/misc/coreboot-toolchain/update.sh   | 33 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/tools/misc/coreboot-toolchain/update-shell.nix
 create mode 100755 pkgs/development/tools/misc/coreboot-toolchain/update.sh

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update-shell.nix b/pkgs/development/tools/misc/coreboot-toolchain/update-shell.nix
new file mode 100644
index 000000000000..37063a8e4476
--- /dev/null
+++ b/pkgs/development/tools/misc/coreboot-toolchain/update-shell.nix
@@ -0,0 +1,5 @@
+with (import <nixpkgs> {});
+
+mkShell {
+  buildInputs = [ nix git cacert getopt nix-update ];
+}
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update.sh b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
new file mode 100755
index 000000000000..f1c687063505
--- /dev/null
+++ b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
@@ -0,0 +1,33 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash update-shell.nix
+
+set -xe
+
+cd "$(dirname "$0")/../.."
+
+nix-update coreboot $@
+
+src="$(nix-build --no-out-link -A coreboot.src)"
+urls=$($src/util/crossgcc/buildgcc -u)
+
+echo '{ fetchurl }: [' > pkgs/coreboot/.files.nix.tmp
+
+for url in $urls
+do
+	name="$(basename $url)"
+	hash="$(nix-prefetch-url "$url")"
+
+	cat << EOF >> pkgs/coreboot/.files.nix.tmp
+  {
+    name = "$name";
+    archive = fetchurl {
+      sha256 = "$hash";
+      url = "$url";
+    };
+  }
+EOF
+
+done
+
+echo ']' >> pkgs/coreboot/.files.nix.tmp
+mv pkgs/coreboot/.files.nix.tmp pkgs/coreboot/files.nix

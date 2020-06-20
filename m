From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] tests: drop -test prefix to match naming style used by NixOS tests
Date: Sat, 20 Jun 2020 11:10:52 +0000
Message-ID: <91160.patch.8d578a53d600@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/8d578a53d600153bc02f26cb3c80cf7bc9845ea6
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/eval-test.nix | 15 ---------------
 tests/eval-test.sh  | 16 ----------------
 tests/eval.nix      | 15 +++++++++++++++
 tests/eval.sh       | 16 ++++++++++++++++
 4 files changed, 31 insertions(+), 31 deletions(-)
 delete mode 100644 tests/eval-test.nix
 delete mode 100755 tests/eval-test.sh
 create mode 100644 tests/eval.nix
 create mode 100755 tests/eval.sh

diff --git a/tests/eval-test.nix b/tests/eval-test.nix
deleted file mode 100644
index e946b0bbef50..000000000000
--- a/tests/eval-test.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  imports = [ <nixos-hardware-profile> ];
-
-  boot.loader.systemd-boot.enable = true;
-
-  fileSystems."/" = {
-    device = "/dev/disk/by-uuid/00000000-0000-0000-0000-000000000000";
-    fsType = "btrfs";
-  };
-
-  nixpkgs.config = {
-    allowBroken = true;
-    allowUnfree = true;
-  };
-}
diff --git a/tests/eval-test.sh b/tests/eval-test.sh
deleted file mode 100755
index f07dc15806b7..000000000000
--- a/tests/eval-test.sh
+++ /dev/null
@@ -1,16 +0,0 @@
-#!/bin/sh
-
-set -e
-
-cd "$(dirname "$0")/.."
-
-for profile in $(find . -name default.nix); do
-  echo evaluating $profile >&2
-
-  nix-build '<nixpkgs/nixos>' \
-    -I nixos-config=tests/eval-test.nix \
-    -I nixos-hardware-profile=$profile \
-    -A system \
-    --dry-run \
-    --show-trace
-done
diff --git a/tests/eval.nix b/tests/eval.nix
new file mode 100644
index 000000000000..e946b0bbef50
--- /dev/null
+++ b/tests/eval.nix
@@ -0,0 +1,15 @@
+{
+  imports = [ <nixos-hardware-profile> ];
+
+  boot.loader.systemd-boot.enable = true;
+
+  fileSystems."/" = {
+    device = "/dev/disk/by-uuid/00000000-0000-0000-0000-000000000000";
+    fsType = "btrfs";
+  };
+
+  nixpkgs.config = {
+    allowBroken = true;
+    allowUnfree = true;
+  };
+}
diff --git a/tests/eval.sh b/tests/eval.sh
new file mode 100755
index 000000000000..0f21fe3f1e90
--- /dev/null
+++ b/tests/eval.sh
@@ -0,0 +1,16 @@
+#!/bin/sh
+
+set -e
+
+cd "$(dirname "$0")/.."
+
+for profile in $(find . -name default.nix); do
+  echo evaluating $profile >&2
+
+  nix-build '<nixpkgs/nixos>' \
+    -I nixos-config=tests/eval.nix \
+    -I nixos-hardware-profile=$profile \
+    -A system \
+    --dry-run \
+    --show-trace
+done

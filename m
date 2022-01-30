From: "andreoss" <andreoss@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stage2: pass verbose flag from stage-1
Date: Sun, 30 Jan 2022 14:50:04 +0000
Message-ID: <157403.patch.9a5bf350ce88@nixpkgs.nixlore.dev>
In-Reply-To: <157403@nixpkgs.nixlore.dev>
References: <157403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157403/commits/9a5bf350ce889c8d2005e9a6f227582462c36334
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #157349
---
 nixos/modules/system/boot/stage-1-init.sh |  2 +-
 nixos/modules/system/boot/stage-2-init.sh | 18 ++++++++++++------
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index f86d4641228c..32a7299f1d70 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -634,6 +634,6 @@ mount --move /sys $targetRoot/sys
 mount --move /dev $targetRoot/dev
 mount --move /run $targetRoot/run
 
-exec env -i $(type -P switch_root) "$targetRoot" "$stage2Init"
+exec env -i - verbose="$verbose" $(type -P switch_root) "$targetRoot" "$stage2Init"
 
 fail # should never be reached
diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index a90f58042d2d..1d7bfcc25fc6 100755
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -2,6 +2,12 @@
 
 systemConfig=@systemConfig@
 
+info() {
+    if [[ -n "${verbose:-}" ]]; then
+        echo "$@"
+    fi
+}
+
 export HOME=/root PATH="@path@"
 
 
@@ -21,10 +27,10 @@ done
 
 
 # Print a greeting.
-echo
-echo -e "\e[1;32m<<< NixOS Stage 2 >>>\e[0m"
-echo
-
+. /etc/os-release || true
+info
+info "[1;32m<<< ${NAME:-NixOS} Stage 2 >>>[0m"
+info
 
 # Normally, stage 1 mounts the root filesystem read/writable.
 # However, in some environments, stage 2 is executed directly, and the
@@ -129,7 +135,7 @@ fi
 
 # Run the script that performs all configuration activation that does
 # not have to be done at boot time.
-echo "running activation script..."
+info "running activation script..."
 $systemConfig/activate
 
 
@@ -168,7 +174,7 @@ exec {logOutFd}>&- {logErrFd}>&-
 
 
 # Start systemd.
-echo "starting systemd..."
+info "starting systemd..."
 
 PATH=/run/current-system/systemd/lib/systemd:@fsPackagesPath@ \
     LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive @systemdUnitPathEnvVar@ \

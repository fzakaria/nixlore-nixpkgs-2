From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] SC2043
Date: Fri, 17 Dec 2021 23:53:27 +0000
Message-ID: <151143.patch.7c3739681932@nixpkgs.nixlore.dev>
In-Reply-To: <151143@nixpkgs.nixlore.dev>
References: <151143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151143/commits/7c3739681932329cba7ab77e408f2d3a1abd8cc7
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1-init.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
index a83e32d4c869..054b3689add3 100644
--- a/nixos/modules/system/boot/stage-1-init.sh
+++ b/nixos/modules/system/boot/stage-1-init.sh
@@ -19,6 +19,7 @@ ln -s @extraUtils@/bin /bin
 
 # Copy the secrets to their needed location
 if [ -d "@extraUtils@/secrets" ]; then
+    # shellcheck disable=SC2043
     for secret in $(cd "@extraUtils@/secrets"; find . -type f); do
         mkdir -p "$(dirname "/$secret")"
         ln -s "@extraUtils@/secrets/$secret" "$secret"
@@ -239,6 +240,7 @@ mkdir -p /lib
 ln -s @modulesClosure@/lib/modules /lib/modules
 ln -s @modulesClosure@/lib/firmware /lib/firmware
 echo @extraUtils@/bin/modprobe > /proc/sys/kernel/modprobe
+# shellcheck disable=SC2043
 for i in @kernelModules@; do
     info "loading module $(basename $i)..."
     modprobe $i
@@ -472,6 +474,7 @@ lustrateRoot () {
 
 
 if test -e /sys/power/resume -a -e /sys/power/disk; then
+    # shellcheck disable=SC2043
     if test -n "@resumeDevice@" && waitDevice "@resumeDevice@"; then
         resumeDev="@resumeDevice@"
         resumeInfo="$(udevadm info -q property "$resumeDev" )"

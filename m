From: "citriqa" <git-noreply@citri.qa>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] makeModulesClosure: remove superfluous modinfo output filtering
Date: Thu, 01 Jun 2023 18:25:02 +0000
Message-ID: <235431.patch.3f918e94ab06@nixpkgs.nixlore.dev>
In-Reply-To: <235431@nixpkgs.nixlore.dev>
References: <235431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235431/commits/3f918e94ab06f598256dccb7477a14b3ed640815
X-GitHub-Login: citriqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has been fixed upstream in
kmod-project/kmod@fa67110f896cdef67f42cbc2206ae2a8524acee6,
released with v29
---
 pkgs/build-support/kernel/modules-closure.sh | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 74bc490eb15c..b9ce4bcbe71c 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -68,17 +68,7 @@ done
 
 mkdir -p $out/lib/firmware
 for module in $(cat closure); do
-    # for builtin modules, modinfo will reply with a wrong output looking like:
-    #   $ modinfo -F firmware unix
-    #   name:           unix
-    #
-    # There is a pending attempt to fix this:
-    #   https://github.com/NixOS/nixpkgs/pull/96153
-    #   https://lore.kernel.org/linux-modules/20200823215433.j5gc5rnsmahpf43v@blumerang/T/#u
-    #
-    # For now, the workaround is just to filter out the extraneous lines out
-    # of its output.
-    for i in $(modinfo -b $kernel --set-version "$version" -F firmware $module | grep -v '^name:'); do
+    for i in $(modinfo -b $kernel --set-version "$version" -F firmware $module); do
         mkdir -p "$out/lib/firmware/$(dirname "$i")"
         echo "firmware for $module: $i"
         for name in "$i" "$i.xz" ""; do

From: "citriqa" <git-noreply@citri.qa>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] makeModulesClosure: include firmware for builtin modules
Date: Thu, 01 Jun 2023 18:25:04 +0000
Message-ID: <235431.patch.77a7757cd9ae@nixpkgs.nixlore.dev>
In-Reply-To: <235431@nixpkgs.nixlore.dev>
References: <235431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235431/commits/77a7757cd9aeb168ceefca625535f1183deb0eb2
X-GitHub-Login: citriqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously, modules-closure.sh was only looking for firmware of
modules that were configured to be added to the initrd.
with this change, modules-closure.sh also collects firmware desired
by the builtin modules, which search for it in the initrd at boot.
---
 pkgs/build-support/kernel/modules-closure.sh | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
index 8befc78e194b..b7a2a7bbad6a 100644
--- a/pkgs/build-support/kernel/modules-closure.sh
+++ b/pkgs/build-support/kernel/modules-closure.sh
@@ -66,9 +66,7 @@ for module in $rootModules; do
     fi
 done
 
-mkdir -p $out/lib/firmware
-for module in $(cat closure); do
-    for i in $(modinfo -b $kernel --set-version "$version" -F firmware $module); do
+copy_blob() {
         mkdir -p "$out/lib/firmware/$(dirname "$i")"
         echo "firmware for $module: $i"
         for name in "$i" "$i.xz" ""; do
@@ -77,8 +75,19 @@ for module in $(cat closure); do
                 break
             fi
         done
+}
+
+mkdir -p $out/lib/firmware
+# copy firmware for loadable modules
+for module in $(cat closure); do
+    for i in $(modinfo -b $kernel --set-version "$version" -F firmware $module); do
+        copy_blob $module "$i"
     done
 done
+# copy firmware for builtin modules
+while IFS=$'\035' read -d '' -r module i; do
+    copy_blob $module "$i"
+done < <(sed --quiet --null-data --regexp-extended 's/^([^=.]*)\.firmware=(.*)/\1\o035\2/p' $kernel/lib/modules/"$version"/modules.builtin.modinfo) # the file contains ~arbitrary strings so we use sed to parse it correctly
 
 # copy module hints for depmod
 cp $kernel/lib/modules/"$version"/modules.{order,builtin{,.modinfo}} -t $out/lib/modules/"$version"

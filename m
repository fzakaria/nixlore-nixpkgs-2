From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] systemd: do not patch test files
Date: Fri, 21 Jan 2022 20:52:00 +0000
Message-ID: <156096.patch.f592c5a7c484@nixpkgs.nixlore.dev>
In-Reply-To: <156096@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096/commits/f592c5a7c484ab50f2be569c9a3c5c984b9e2a15
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do not run them, so it is unnecessary work.
---
 pkgs/os-specific/linux/systemd/default.nix | 22 +++-------------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 3030234b497e..8ae68d180843 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -541,17 +541,6 @@ stdenv.mkDerivation {
             "src/analyze/test-verify.c"
             "src/test/test-env-file.c"
             "src/test/test-fileio.c"
-            "test/test-execute/exec-systemcallfilter-failing2.service"
-            "test/test-execute/exec-systemcallfilter-failing3.service"
-            "test/test-execute/exec-systemcallfilter-failing.service"
-            "test/testsuite-06.units/hola.service"
-            "test/udev-test.pl"
-            "test/units/hello.service"
-            "test/units/testsuite-07.sh"
-            "test/units/testsuite-15.sh"
-            "test/units/testsuite-17.05.sh"
-            "test/units/testsuite-40.sh"
-            "test/units/unstoppable.service"
           ];
         }
         {
@@ -565,11 +554,6 @@ stdenv.mkDerivation {
           replacement = "$out/lib/systemd/systemd-fsck";
           where = [
             "man/systemd-fsck@.service.xml"
-            "test/test-fstab-generator.sh"
-            "test/test-fstab-generator/test-12-dev-sdx.expected/systemd-fsck-root.service"
-            "test/test-fstab-generator/test-13-label.expected/systemd-fsck-root.service"
-            "test/test-fstab-generator/test-14-uuid.expected/systemd-fsck-root.service"
-            "test/test-fstab-generator/test-15-partuuid.expected/systemd-fsck-root.service"
           ];
         }
       ] ++ lib.optionals withImportd [
@@ -599,9 +583,9 @@ stdenv.mkDerivation {
         map (path: "substituteInPlace ${path} --replace '${search}' \"${replacement}\"") where;
       mkEnsureSubstituted = { replacement, search, where }:
         ''
-          if [[ $(grep -r '${search}' | grep -v "${replacement}" | grep -v NEWS | wc -l) -gt 0 ]]; then
-            echo "Not all references to '${search}' have been replace. Found the following matches:"
-            grep '${search}' -r | grep -v "${replacement}" | grep -v NEWS
+          if [[ $(grep -r '${search}' | grep -v "${replacement}" | grep -Ev 'NEWS|^test/' | wc -l) -gt 0 ]]; then
+            echo "Not all references to '${search}' have been replaced. Found the following matches:"
+            grep '${search}' -r | grep -v "${replacement}" | grep -Ev 'NEWS|^test/'
             exit 1
           fi
         '';

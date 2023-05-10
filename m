From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] testers.testDarwinCodesign: init
Date: Wed, 10 May 2023 07:43:18 +0000
Message-ID: <231030.patch.c6d5690c0268@nixpkgs.nixlore.dev>
In-Reply-To: <231030@nixpkgs.nixlore.dev>
References: <231030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231030/commits/c6d5690c0268889761b48eccd0afce94c90ef641
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix        |  2 +
 .../testers/testDarwinCodesign/tester.nix     | 38 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/build-support/testers/testDarwinCodesign/tester.nix

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 542133dd959a..799791eed9f0 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -124,4 +124,6 @@
   hasPkgConfigModule = callPackage ./hasPkgConfigModule/tester.nix { };
 
   testMetaPkgConfig = callPackage ./testMetaPkgConfig/tester.nix { };
+
+  testDarwinCodesign = callPackage ./testDarwinCodesign/tester.nix { };
 }
diff --git a/pkgs/build-support/testers/testDarwinCodesign/tester.nix b/pkgs/build-support/testers/testDarwinCodesign/tester.nix
new file mode 100644
index 000000000000..8d1bacb2cf2f
--- /dev/null
+++ b/pkgs/build-support/testers/testDarwinCodesign/tester.nix
@@ -0,0 +1,38 @@
+{ lib, runCommand }:
+
+# Reference: https://eclecticlight.co/2022/09/17/how-to-check-an-apps-signature
+
+{ package
+, path
+
+# Whether to require the app to be notarized
+, requireNotarization ? false
+
+# The Team ID to expect
+, teamId ? null
+}:
+
+runCommand "${package.name}-test-codesign" {
+  # Unfortunately, we do depend on the system codesign and spctl
+  __noChroot = true;
+
+  meta.platforms = lib.platforms.darwin;
+} (''
+  mkdir -p $out
+  path="${package}/${path}"
+
+  echo "checking that $path is signed..."
+  /usr/bin/codesign -dvvv --requirements - $path 2>&1 | tee $out/codesign.out
+  echo
+'' + lib.optionalString requireNotarization ''
+  echo "checking that $path is notarized..."
+  /usr/sbin/spctl -a -vv $path 2>&1 | tee $out/spctl.out
+  echo
+'' + lib.optionalString (teamId != null) ''
+  echo "checking that $path is signed with the correct Team ID..."
+  teamId=$(grep -E '^TeamIdentifier=' $out/codesign.out | cut -d'=' -f2)
+  if [[ "$teamId" != "${teamId}" ]]; then
+    echo "ERROR: expected ${teamId}, got $teamId"
+    exit 1
+  fi
+'')

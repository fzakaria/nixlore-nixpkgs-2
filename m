From: "Pegasust" <pegasucksgg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xcbuild: propagatedBuildInputs should be derivations, not path strings
Date: Sun, 09 Jul 2023 08:09:34 +0000
Message-ID: <242431.patch.133c03ba7b8f@nixpkgs.nixlore.dev>
In-Reply-To: <242431@nixpkgs.nixlore.dev>
References: <242431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242431/commits/133c03ba7b8fd73813441feba2c392fe2b99d2ae
X-GitHub-Login: Pegasust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xcbuild/wrapper.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
index 9c8c846e5cca..309781d66e7e 100644
--- a/pkgs/development/tools/xcbuild/wrapper.nix
+++ b/pkgs/development/tools/xcbuild/wrapper.nix
@@ -112,7 +112,13 @@ runCommand "xcodebuild-${xcbuild.version}" {
   inherit (xcbuild) meta;
 
   # ensure that the toolchain goes in PATH
-  propagatedBuildInputs = [ "${toolchains}/XcodeDefault.xctoolchain" ];
+  propagatedBuildInputs = [
+    (runCommand "xcodebuild-xctoolchain-${xcbuild.version}" {} ''
+      mkdir -p $out
+      cp -r "${toolchains}/XcodeDefault.xctoolchain" $out
+    ''
+    )
+  ];
 
   passthru = {
     inherit xcbuild xcrun;

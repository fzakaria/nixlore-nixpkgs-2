From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lm4tools: use `hostPlatform.emulator` for tests
Date: Sat, 28 May 2022 00:46:19 +0000
Message-ID: <175052.patch.8f048e0ea88b@nixpkgs.nixlore.dev>
In-Reply-To: <175052@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052/commits/8f048e0ea88bd61593d3650004117a9cc462b7e1
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/lm4tools/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/embedded/lm4tools/default.nix b/pkgs/development/embedded/lm4tools/default.nix
index 5df672d97a4a..c8b87322d827 100644
--- a/pkgs/development/embedded/lm4tools/default.nix
+++ b/pkgs/development/embedded/lm4tools/default.nix
@@ -5,6 +5,7 @@
 , libusb1
 , darwin
 , testers
+, buildPackages
 # As per the README, `lmicdiusb` is not supported on Windows since it needs
 # `poll`:
 # https://github.com/utzig/lm4tools/blob/61a7d17b85e9b4b040fdaf84e02599d186f8b585/README.md#L15
@@ -74,10 +75,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   # `lmicdiusb` has no help text so we don't check that it can run.
   doCheck = true;
-  passthru.tests = {
+  passthru.tests = let
+    inherit (stdenv) hostPlatform;
+    emulatorAvailable = hostPlatform.emulatorAvailable buildPackages;
+    emulator = hostPlatform.emulator buildPackages;
+    binary = lib.getExe finalAttrs.finalPackage;
+    extension = hostPlatform.extensions.executable;
+    # Wine needs `$HOME` to be writable.
+    prelude = lib.optionalString hostPlatform.isWindows "HOME=$(realpath .) ";
+  in lib.optionalAttrs emulatorAvailable {
     lm4flash = testers.testVersion {
       package = finalAttrs.finalPackage;
-      command = "${finalAttrs.finalPackage.meta.mainProgram} -V";
+      command = prelude + "${emulator} ${binary}${extension} -V";
     };
   };
 

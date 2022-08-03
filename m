From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] garble: move to development/tools
Date: Wed, 03 Aug 2022 07:21:58 +0000
Message-ID: <184958.patch.dac668d22229@nixpkgs.nixlore.dev>
In-Reply-To: <184958@nixpkgs.nixlore.dev>
References: <184958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184958/commits/dac668d22229bfed0c30f618d089a1481d3b96de
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/garble.nix          | 35 -----------------------
 pkgs/development/tools/garble/default.nix | 35 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +-
 3 files changed, 36 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/build-support/go/garble.nix
 create mode 100644 pkgs/development/tools/garble/default.nix

diff --git a/pkgs/build-support/go/garble.nix b/pkgs/build-support/go/garble.nix
deleted file mode 100644
index 502aba4e64a7..000000000000
--- a/pkgs/build-support/go/garble.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ stdenv
-, buildGoModule
-, fetchFromGitHub
-, lib
-, git
-}:
-buildGoModule rec {
-  pname = "garble";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "burrowers";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-VeqF1MB8knM+NtG9Y+x1g2OF7LFZRC8/c8jicGP3vpo=";
-  };
-
-  vendorSha256 = "sha256-FQMeA6VUDQa6wpvMoYsigkzukQ0dArAkysiksJWq+iY=";
-
-  # Used for some of the tests.
-  checkInputs = [git];
-
-  preBuild = lib.optionalString (!stdenv.isx86_64) ''
-    # The test assumex amd64 assembly
-    rm testdata/scripts/asm.txt
-  '';
-
-  meta = {
-    description = "Obfuscate Go code by wrapping the Go toolchain";
-    homepage = "https://github.com/burrowers/garble/";
-    maintainers = with lib.maintainers; [ davhau ];
-    license = lib.licenses.bsd3;
-    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/garble.x86_64-darwin
-  };
-}
diff --git a/pkgs/development/tools/garble/default.nix b/pkgs/development/tools/garble/default.nix
new file mode 100644
index 000000000000..502aba4e64a7
--- /dev/null
+++ b/pkgs/development/tools/garble/default.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, buildGoModule
+, fetchFromGitHub
+, lib
+, git
+}:
+buildGoModule rec {
+  pname = "garble";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "burrowers";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-VeqF1MB8knM+NtG9Y+x1g2OF7LFZRC8/c8jicGP3vpo=";
+  };
+
+  vendorSha256 = "sha256-FQMeA6VUDQa6wpvMoYsigkzukQ0dArAkysiksJWq+iY=";
+
+  # Used for some of the tests.
+  checkInputs = [git];
+
+  preBuild = lib.optionalString (!stdenv.isx86_64) ''
+    # The test assumex amd64 assembly
+    rm testdata/scripts/asm.txt
+  '';
+
+  meta = {
+    description = "Obfuscate Go code by wrapping the Go toolchain";
+    homepage = "https://github.com/burrowers/garble/";
+    maintainers = with lib.maintainers; [ davhau ];
+    license = lib.licenses.bsd3;
+    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/garble.x86_64-darwin
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25f534093c8e..7ee9c0c3c26c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17750,7 +17750,7 @@ with pkgs;
 
   ganv = callPackage ../development/libraries/ganv { };
 
-  garble = callPackage ../build-support/go/garble.nix {
+  garble = callPackage ../development/tools/garble {
     # pinned due to build failure or vendoring problems. When unpinning double check with: nix-build -A $name.go-modules --rebuild
     buildGoModule = buildGo117Module;
   };

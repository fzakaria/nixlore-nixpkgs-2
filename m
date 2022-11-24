From: "Grubben" <antoniomsprc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nyan: init at 0.2.0
Date: Thu, 24 Nov 2022 17:56:52 +0000
Message-ID: <202714.patch.afd6aef72e5f@nixpkgs.nixlore.dev>
In-Reply-To: <202714@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714/commits/afd6aef72e5f7cbbaa73741117c91fe19bd39237
X-GitHub-Login: Grubben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nyan/default.nix | 40 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/libraries/nyan/default.nix

diff --git a/pkgs/development/libraries/nyan/default.nix b/pkgs/development/libraries/nyan/default.nix
new file mode 100644
index 000000000000..3fc6c6d678a8
--- /dev/null
+++ b/pkgs/development/libraries/nyan/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, clang_14
+, cmake
+, flex
+}:
+
+stdenv.mkDerivation {
+  pname = "nyan";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "SFTtech";
+    repo = "nyan";
+    rev = "7b5517f8c3c17b1fb2483f6dec882ccb84b70bbb";
+    sha256 = "sha256-9pTWXgbGNrvA6o90TDbouUJx9Q6xpSN+aGbnwXKm0V4=";
+  };
+
+  nativeBuildInputs = [
+    clang_14 # Just clang doesn't work on MACOS
+    cmake
+  ];
+
+  buildInputs = [
+    flex
+  ];
+
+  meta = with lib; {
+    description = "A data description language";
+    longDescription = ''
+      Nyan stores hierarchical objects with key-value pairs in a database with the key idea that changes in a parent affect all children. We created nyan because there existed no suitable language to properly represent the enormous complexity of storing the data for openage.
+    '';
+    homepage = "https://openage.sft.mx";
+    license = licenses.lgpl3;
+    maintainers = with maintainers; [ Grubben ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72258427e784..648a50aaa0ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37724,6 +37724,8 @@ with pkgs;
 
   zxing-cpp = callPackage ../development/libraries/zxing-cpp { };
 
+  nyan = callPackage ../development/libraries/nyan { };
+
   bullet = callPackage ../development/libraries/bullet {
     inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL;
   };

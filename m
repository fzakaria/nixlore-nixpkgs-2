From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ipu6-camera-bin: 2022-11-12 -> 2023-02-08
Date: Fri, 07 Apr 2023 13:50:08 +0000
Message-ID: <225160.patch.62c69e9f3a73@nixpkgs.nixlore.dev>
In-Reply-To: <225160@nixpkgs.nixlore.dev>
References: <225160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225160/commits/62c69e9f3a73befb160cfe0cd3f77f5559fa7a71
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/ipu6-camera-bins/default.nix  | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix b/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
index bad61f02ad94..7e0fb379107d 100644
--- a/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
+++ b/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
@@ -1,6 +1,9 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, autoPatchelfHook
+, expat
+, zlib
 
 # Pick one of
 # - ipu6 (Tiger Lake)
@@ -10,17 +13,24 @@
 
 stdenv.mkDerivation {
   pname = "${ipuVersion}-camera-bin";
-  version = "unstable-2022-11-12";
+  version = "unstable-2023-02-08";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "ipu6-camera-bins";
-    rev = "4694ba7ee51652d29ef41e7fde846b83a2a1c53b";
-    hash = "sha256-XPT3dbV6Kl1/TEeiQESF4Q4s95hjtiv4VLlqlahQXqE=";
+    rev = "276859fc6de83918a32727d676985ec40f31af2b";
+    hash = "sha256-QnedM2UBbGyd2wIF762Mi+VkDZYtC6MifK4XGGxlUzw=";
   };
 
   sourceRoot = "source/${ipuVersion}";
 
+  nativeBuildInputs = [
+    autoPatchelfHook
+    stdenv.cc.cc.lib
+    expat
+    zlib
+  ];
+
   installPhase = ''
     runHook preInstall
 

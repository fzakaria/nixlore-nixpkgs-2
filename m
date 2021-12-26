From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ethminer: 0.19.0 -> 0.20.0
Date: Sun, 26 Dec 2021 06:45:35 +0000
Message-ID: <152191.patch.a97898ccc62d@nixpkgs.nixlore.dev>
In-Reply-To: <152191@nixpkgs.nixlore.dev>
References: <152191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152191/commits/a97898ccc62d6135c740460f8212406b89cacb39
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ethminer/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
index e159622bc8e1..9e9b9eae8762 100644
--- a/pkgs/tools/misc/ethminer/default.nix
+++ b/pkgs/tools/misc/ethminer/default.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation rec {
   pname = "ethminer";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src =
     fetchFromGitHub {
       owner = "ethereum-mining";
       repo = "ethminer";
-      rev = "v${version}";
-      sha256 = "1kyff3vx2r4hjpqah9qk99z6dwz7nsnbnhhl6a76mdhjmgp1q646";
+      rev = "e55fbdc2f985b852de61c1b541eb1570ad69dbf0"; # https://github.com/ethereum-mining/ethminer/pull/2377; FIXME change once upstream releases
+      sha256 = "sha256-ugKMuoBqEztCrOltNK+VXTKZjgwjyHr6pLn+xenhCDA=";
       fetchSubmodules = true;
     };
 
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
   ];
 
   preConfigure = ''
-    sed -i 's/_lib_static//' libpoolprotocols/CMakeLists.txt
+    substituteInPlace libpoolprotocols/CMakeLists.txt --replace _static ""
   '';
 
   postInstall = ''

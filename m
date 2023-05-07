From: =?utf-8?q?Do=C4=9Fu_Us?= <uspro@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geekbench: 6.0.1 -> 6.0.3
Date: Sun, 07 May 2023 14:17:58 +0000
Message-ID: <230529.patch.590131f42f82@nixpkgs.nixlore.dev>
In-Reply-To: <230529@nixpkgs.nixlore.dev>
References: <230529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230529/commits/590131f42f82f116ba784f1191b3c42a35b11312
X-GitHub-Login: usdogu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/geekbench/6.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/geekbench/6.nix b/pkgs/tools/misc/geekbench/6.nix
index 46b1cbe71968..be1f32d8e62e 100644
--- a/pkgs/tools/misc/geekbench/6.nix
+++ b/pkgs/tools/misc/geekbench/6.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "geekbench";
-  version = "6.0.1";
+  version = "6.0.3";
 
   src = fetchurl {
     url = "https://cdn.geekbench.com/Geekbench-${version}-Linux.tar.gz";
-    hash = "sha256-RrfyB7RvYWkVCbjblLIPOFcZjUR/fJHk1Em1HP74kmY=";
+    hash = "sha256-08c5YBKljeFo31Y7WHEnLLiJdFJm8RfkY2Q44C2dp7k=";
   };
 
   dontConfigure = true;
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
 
+  buildInputs = [ stdenv.cc.cc.lib ];
+
   installPhase = ''
     runHook preInstall
 

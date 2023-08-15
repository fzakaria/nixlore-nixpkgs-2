From: "Aldwin Vlasblom" <aldwin@avaq.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python310Packages.paddlepaddle: add aarch64-darwin support
Date: Tue, 15 Aug 2023 08:52:14 +0000
Message-ID: <249297.patch.6fa6a46e2f7c@nixpkgs.nixlore.dev>
In-Reply-To: <249297@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297/commits/6fa6a46e2f7c408c0045671160b2a87cb6a72314
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/paddlepaddle/binary-hashes.nix      | 10 ++++++++++
 .../python-modules/paddlepaddle/default.nix            |  2 +-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix b/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix
index a07e4e611089..20f6646c9527 100644
--- a/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix
+++ b/pkgs/development/python-modules/paddlepaddle/binary-hashes.nix
@@ -15,6 +15,16 @@ let
         cp310 = "sha256-2c1hjwNCOOOx9tVfBk+Pyk/pF0m/2tAmRsBH91834eM=";
       };
     };
+    aarch64-darwin = {
+      platform = "macosx_11_0_arm64";
+      hashes = {
+        cp39 = "sha256-JhYNTOx1UkuNf/63lHXBDry6FQjPnbIB8jU5jKcyX2k=";
+        cp310 = "sha256-4ltYEYm2OzPBc6D2bQt2dEh6Sz+5m1mMKGGYgQGLSAY=";
+      };
+    };
+
+    # Satisfy ofborg:
+    aarch64-linux = {platform = ""; hashes = {cp39 = ""; cp310 = "";};};
   };
   selected = all."${system}";
 in
diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index 4c58ca737b94..449cbeb6e446 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -69,6 +69,6 @@ buildPythonPackage {
     homepage = "https://github.com/PaddlePaddle/Paddle";
     license = licenses.asl20;
     maintainers = with maintainers; [ happysalada ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
 }

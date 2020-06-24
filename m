From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] curl: apply patches for CVE-2020-8169 and CVE-2020-8177
Date: Wed, 24 Jun 2020 13:54:45 +0000
Message-ID: <91408.patch.039c3c9ea7f1@nixpkgs.nixlore.dev>
In-Reply-To: <91408@nixpkgs.nixlore.dev>
References: <91408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91408/commits/039c3c9ea7f1119e63600547edd0480777b6765c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
index 67ed53a17ead..5d86a91a5314 100644
--- a/pkgs/tools/networking/curl/default.nix
+++ b/pkgs/tools/networking/curl/default.nix
@@ -39,6 +39,22 @@ stdenv.mkDerivation rec {
     sha256 = "1l19b2xmzwjl2fqlbv46kwlz1823miaxczyx2a5lz8k7mmigw2x5";
   };
 
+  patches = [
+    # remove these two patches for cURL >= 7.71.0
+    (fetchurl {
+      # https://www.openwall.com/lists/oss-security/2020/06/24/1
+      name = "CVE-2020-8169.patch";
+      url = "https://github.com/curl/curl/commit/600a8cded447cd.patch";
+      sha256 = "10qdh995mgaxza3va7r7gl1xkyfidbhk09i5srm9h59ml4fqm36r";
+    })
+    (fetchurl {
+      # https://www.openwall.com/lists/oss-security/2020/06/24/2
+      name = "CVE-2020-8177.patch";
+      url = "https://github.com/curl/curl/commit/8236aba58542c5f.patch";
+      sha256 = "08zwizkbwy2blcqza4681099cd13z3ww2lq5ypnf2c5zsysnv48a";
+    })
+  ];
+
   outputs = [ "bin" "dev" "out" "man" "devdoc" ];
   separateDebugInfo = stdenv.isLinux;
 

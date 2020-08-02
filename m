From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] honggfuzz: patch hfuzz-cc.c to fix path to buildtime-provided clang
Date: Sun, 02 Aug 2020 03:03:54 +0000
Message-ID: <94506.patch.8d26dd66cc0a@nixpkgs.nixlore.dev>
In-Reply-To: <94506@nixpkgs.nixlore.dev>
References: <94506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94506/commits/8d26dd66cc0ae7b5e5d3815d58fe228fbbc8a5ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i judged this slightly better than using a wrapper
---
 pkgs/tools/security/honggfuzz/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/security/honggfuzz/default.nix b/pkgs/tools/security/honggfuzz/default.nix
index 2846cf77b331..71146b15ea3d 100644
--- a/pkgs/tools/security/honggfuzz/default.nix
+++ b/pkgs/tools/security/honggfuzz/default.nix
@@ -13,6 +13,12 @@ let
       rev = "${version}";
       sha256 = "0dcl5a5jykgfmnfj42vl7kah9k26wg38l2g6yfh5pssmlf0nax33";
     };
+
+    postPatch = ''
+      substituteInPlace hfuzz_cc/hfuzz-cc.c \
+        --replace '"clang' '"${clang}/bin/clang'
+    '';
+
     enableParallelBuilding = true;
 
     nativeBuildInputs = [ makeWrapper ];

From: "jackyliu16" <18922251299@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openblas: Enable loongarch64-linux
Date: Sun, 30 Apr 2023 07:37:34 +0000
Message-ID: <229073.patch.e7038aee97fb@nixpkgs.nixlore.dev>
In-Reply-To: <229073@nixpkgs.nixlore.dev>
References: <229073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229073/commits/e7038aee97fb7b7d096549e68de17d6307567620
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  ref:
    https://www.phoronix.com/news/OpenBLAS-0.3.18-Released
    https://github.com/xianyi/OpenBLAS/blob/develop/TargetList.txt
---
 .../libraries/science/math/openblas/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 36c412f8de71..257597e5accb 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -106,6 +106,13 @@ let
       DYNAMIC_ARCH = setDynamicArch false;
       USE_OPENMP = true;
     };
+
+    loongarch64-linux = {
+      BINARY = 64;
+      TARGET = setTarget "LOONGSONGENERIC";
+      DYNAMIC_ARCH = setDynamicArch false;
+      USE_OPENMP = true;
+    };
   };
 in
 

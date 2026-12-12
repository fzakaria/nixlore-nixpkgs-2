From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.CryptDSAGMP: init at 0.02
Date: Sat, 12 Dec 2026 21:23:24 +0000
Message-ID: <601540.patch.d1f6ba2b7ed8@nixpkgs.nixlore.dev>
In-Reply-To: <601540@nixpkgs.nixlore.dev>
References: <601540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601540/commits/d1f6ba2b7ed8d991a3f6bc9687c11bfb606beed9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 658a29ab17f6579da6434a14f12dfd3977487872)
---
 pkgs/top-level/perl-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index f1dc060d3f4d..a34fc79e4b7f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7262,6 +7262,28 @@ with self;
     };
   };
 
+  CryptDSAGMP = buildPerlPackage {
+    pname = "Crypt-DSA-GMP";
+    version = "0.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/D/DA/DANAJ/Crypt-DSA-GMP-0.02.tar.gz";
+      hash = "sha256-PQ7lesF5x38PfiV4rLD/v8OAIxQIPJ6yJuXto2YiCcU=";
+    };
+    propagatedBuildInputs = [
+      CryptRandomSeed
+      DataBuffer
+      MathBigIntGMP
+      MathPrimeUtilGMP
+    ];
+    meta = {
+      description = "DSA Signatures and Key Generation";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   CryptECB = buildPerlPackage {
     pname = "Crypt-ECB";
     version = "2.22";

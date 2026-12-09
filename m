From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.CryptDSAGMP: init at 0.02
Date: Wed, 09 Dec 2026 09:20:26 +0000
Message-ID: <599759.patch.658a29ab17f6@nixpkgs.nixlore.dev>
In-Reply-To: <599759@nixpkgs.nixlore.dev>
References: <599759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599759/commits/658a29ab17f6579da6434a14f12dfd3977487872
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209092026.Su66BEu5M51SsCwe4p7i9YVj8sSHU9jp3KThpJPSlTw@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/perl-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e26043a41b426..6d30ce022eaee 100644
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

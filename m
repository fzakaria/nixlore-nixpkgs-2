From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] perlPackages.ProcPIDFile: init at 1.29
Date: Mon, 10 Jul 2023 15:05:00 +0000
Message-ID: <242659.patch.d92d6458bc99@nixpkgs.nixlore.dev>
In-Reply-To: <242659@nixpkgs.nixlore.dev>
References: <242659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242659/commits/d92d6458bc99617305ea8b4ae9b7e271ce69dda4
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6df1a35d451c..fabee42dd0c1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20214,6 +20214,21 @@ with self; {
     };
   };
 
+  ProcPIDFile= buildPerlPackage {
+      pname = "Proc-PID-File";
+      version = "1.29";
+      src = fetchurl {
+        url = "mirror://cpan/authors/id/D/DM/DMITRI/Proc-PID-File-1.29.tar.gz";
+        hash = "sha256-O87aSd8YLT2BaLcMKlGyBW8v1FlQptBCipmS/TVc1KQ=";
+      };
+      # propagatedBuildInputs = [ ProcProcessTable ];
+      meta = {
+        description = "Manage process id files";
+        homepage = "https://github.com/dtikhonov/Proc-PID-File";
+        license = with lib.licenses; [ artistic1 gpl1Plus ];
+      };
+    };
+
   ProcFind = buildPerlPackage {
     pname = "Proc-Find";
     version = "0.051";

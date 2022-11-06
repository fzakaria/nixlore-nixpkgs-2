From: "Holger Peters" <holger.peters@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.FileFindRuleVCS: init at 1.08
Date: Sun, 06 Nov 2022 15:41:40 +0000
Message-ID: <199860.patch.c639032da58f@nixpkgs.nixlore.dev>
In-Reply-To: <199860@nixpkgs.nixlore.dev>
References: <199860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199860/commits/c639032da58fe48458aca0c5eb4abb92cc170dcb
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6e92eecf8375..f796d13cb381 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9214,6 +9214,20 @@ let
     };
   };
 
+  FileFindRuleVCS = buildPerlPackage {
+    pname = "File-Find-Rule-VCS";
+    version = "1.08";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/A/AD/ADAMK/File-Find-Rule-VCS-1.08.tar.gz";
+      sha256 = "15a857b9869f474314e1497aa8ef3a8563bf83275f98121dad57aabae11acb9a";
+    };
+    propagatedBuildInputs = [ FileFindRule TextGlob ];
+    meta = {
+      description = "Exclude files/directories for Version Control Systems";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   FileFinder = buildPerlPackage {
     pname = "File-Finder";
     version = "0.53";

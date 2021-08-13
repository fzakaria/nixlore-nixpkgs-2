From: "Thomas Sean Dominic Kelly" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/40] perlPackages.TestDeepJSON: init at 0.05
Date: Fri, 13 Aug 2021 12:05:23 +0000
Message-ID: <133753.patch.df2b12d5722d@nixpkgs.nixlore.dev>
In-Reply-To: <133753@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753/commits/df2b12d5722d9fddcc0d18781c181d483f8ec4f4
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index abcb865a098c..4ebae99d55cc 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20950,6 +20950,22 @@ let
     };
   };
 
+  TestDeepJSON = buildPerlModule {
+    pname = "Test-Deep-JSON";
+    version = "0.05";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/M/MO/MOTEMEN/Test-Deep-JSON-0.05.tar.gz";
+      sha256 = "aec8571b9e31b7301e26132c132c6800952dc089c645d76954a3ad1a6b350858";
+    };
+    buildInputs = [ ModuleBuildTiny ];
+    propagatedBuildInputs = [ ExporterLite JSONMaybeXS TestDeep ];
+    meta = {
+      homepage = "https://github.com/motemen/perl5-Test-Deep-JSON";
+      description = "Compare JSON with Test::Deep";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   TestDeepType = buildPerlPackage {
     pname = "Test-Deep-Type";
     version = "0.008";

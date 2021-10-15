From: "Thomas Sean Dominic Kelly" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] perlPackages.XMLEncoding: init at 2.11
Date: Fri, 15 Oct 2021 04:18:27 +0000
Message-ID: <141704.patch.0a3c9598f9b7@nixpkgs.nixlore.dev>
In-Reply-To: <141704@nixpkgs.nixlore.dev>
References: <141704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141704/commits/0a3c9598f9b72b74f341e448945b02ba3f743385
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8c6882929aeb..b25fc912b75f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24016,6 +24016,20 @@ let
     };
   };
 
+  XMLEncoding = buildPerlPackage {
+    pname = "XML-Encoding";
+    version = "2.11";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/S/SH/SHAY/XML-Encoding-2.11.tar.gz";
+      sha256 = "a50e41af0a79b882d48816b95681f38a55af1e6a88828dcd96374a8bde2305a1";
+    };
+    propagatedBuildInputs = [ XMLParser ];
+    meta = {
+      description = "A perl module for parsing XML encoding maps";
+      license = with lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   XMLDOM = buildPerlPackage {
     pname = "XML-DOM";
     version = "1.46";

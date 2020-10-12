From: "Thomas Droxler" <thomas.droxler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] perlPackages.FileLoadLines: init at 0.02
Date: Mon, 12 Oct 2020 08:53:01 +0000
Message-ID: <100295.patch.f6037690c176@nixpkgs.nixlore.dev>
In-Reply-To: <100295@nixpkgs.nixlore.dev>
References: <100295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100295/commits/f6037690c176acafd4493e25c49c3df9d1523c94
X-GitHub-Login: tdroxler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e8315d2d58db..4d963cc4a06c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7815,6 +7815,19 @@ let
     propagatedBuildInputs = [ HTTPDate ];
   };
 
+  FileLoadLines = buildPerlPackage {
+    pname = "File-LoadLines";
+    version = "0.02";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JV/JV/File-LoadLines-0.02.tar.gz";
+      sha256 = "ab0c1c31cf7b694dd3c9a0707098f7483763d46b60799a7f496ea0588be46b7b";
+    };
+    meta = {
+      description = "Load lines from file";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   FileMimeInfo = buildPerlPackage {
     pname = "File-MimeInfo";
     version = "0.29";

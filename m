From: "Thomas Droxler" <thomas.droxler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] perlPackages.AppPackager: init at 1.430.1
Date: Mon, 12 Oct 2020 08:53:00 +0000
Message-ID: <100295.patch.b77e30043e2e@nixpkgs.nixlore.dev>
In-Reply-To: <100295@nixpkgs.nixlore.dev>
References: <100295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100295/commits/b77e30043e2ef90359b6a32269ace848073f7c0d
X-GitHub-Login: tdroxler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c9b6f783649e..e8315d2d58db 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -597,6 +597,19 @@ let
     };
   };
 
+  AppPackager =  buildPerlPackage {
+    pname = "App-Packager";
+    version = "1.430.1";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/J/JV/JV/App-Packager-1.430.1.tar.gz";
+      sha256 = "57f4d014458387f9e2ed2dfd8615d1e2545b8a6504b10af22486578d8be374a3";
+    };
+    meta = {
+      description = "Abstraction for Packagers";
+      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
+    };
+  };
+
   Appperlbrew = buildPerlModule {
     pname = "App-perlbrew";
     version = "0.88";

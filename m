From: =?utf-8?q?Bla=C5=BE_Hrastnik?= <blaz@mxxn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] Revert "[nix-update-cpan] perlPackages.HTTPDaemon: 6.01 -> 6.12"
Date: Sat, 06 Feb 2021 04:02:11 +0000
Message-ID: <112095.patch.33fd4153ccaf@nixpkgs.nixlore.dev>
In-Reply-To: <112095@nixpkgs.nixlore.dev>
References: <112095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112095/commits/33fd4153ccaf390df83a0400b7fd71833d6ba903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a0d34c753b85e8207510f0e4d9001906250973e4.
---
 pkgs/top-level/perl-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b87e528d4afe..533693cb1eb0 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9703,12 +9703,11 @@ let
 
   HTTPDaemon = buildPerlPackage {
     pname = "HTTP-Daemon";
-    version = "6.12";
+    version = "6.01";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/O/OA/OALDERS/HTTP-Daemon-6.12.tar.gz";
-      sha256 = "19hz9r6f1p406fk1pqyd99h96ipxsmknh4fh1xw0qrrq1k8vwiyz";
+      url = "mirror://cpan/authors/id/G/GA/GAAS/HTTP-Daemon-6.01.tar.gz";
+      sha256 = "1hmd2isrkilf0q0nkxms1q64kikjmcw9imbvrjgky6kh89vqdza3";
     };
-    buildInputs = [ CPANMetaCheck ModuleBuildTiny TestNeeds ];
     propagatedBuildInputs = [ HTTPMessage ];
     meta = {
       description = "A simple http server class";

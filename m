From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/49] git: 2.33.2 -> 2.33.3
Date: Tue, 19 Apr 2022 14:54:41 +0000
Message-ID: <169338.patch.4670b4ee8b61@nixpkgs.nixlore.dev>
In-Reply-To: <169338@nixpkgs.nixlore.dev>
References: <169338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169338/commits/4670b4ee8b61baf8d4fe0352aec1025afd6bf682
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To address usability issues in the recent security releases
(0e6c141c9eb), where each "safe" directory has to be
listed on the safe.directory configuration variables:
https://lore.kernel.org/git/xmqq1qy04iqa.fsf@gitster.g/
---
 .../version-management/git-and-tools/git/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index 39b90af07077..efd70289eab1 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -25,7 +25,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.33.2";
+  version = "2.33.3";
   svn = subversionClient.override { perlBindings = perlSupport; };
 
   gitwebPerlLibs = with perlPackages; [ CGI HTMLParser CGIFast FCGI FCGIProcManager HTMLTagCloud ];
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    sha256 = "16rnd6fp8w727cdcl4lx5d96ldl2r8kflr0602szh9z945g4h53c";
+    sha256 = "15xjczyj42nigj9a03hmijh1hs175wyxrzj2dl6pckrqvz773v4f";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";

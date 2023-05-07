From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/45] git: 2.38.4 -> 2.38.5
Date: Sun, 07 May 2023 05:48:06 +0000
Message-ID: <230451.patch.6d0762126295@nixpkgs.nixlore.dev>
In-Reply-To: <230451@nixpkgs.nixlore.dev>
References: <230451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230451/commits/6d0762126295d79739aa941c56c682212c6f8054
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-25652, CVE-2023-25815 and CVE-2023-29007.

Changelog:
https://raw.githubusercontent.com/git/git/v2.40.1/Documentation/RelNotes/2.30.9.txt
---
 .../version-management/git-and-tools/git/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
index cce4ae5ea5b3..21c5d7174e25 100644
--- a/pkgs/applications/version-management/git-and-tools/git/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/git/default.nix
@@ -28,7 +28,7 @@ assert sendEmailSupport -> perlSupport;
 assert svnSupport -> perlSupport;
 
 let
-  version = "2.38.4";
+  version = "2.38.5";
   svn = subversionClient.override { perlBindings = perlSupport; };
   gitwebPerlLibs = with perlPackages; [ CGI HTMLParser CGIFast FCGI FCGIProcManager HTMLTagCloud ];
 in
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://www.kernel.org/pub/software/scm/git/git-${version}.tar.xz";
-    sha256 = "cKUKDxzVYT1sil7nqPprLey7bwXZPXzkh6Zwx/gOBIs=";
+    sha256 = "sha256-8bPTloRUWhlUo6tuEZckBcjrLPFq4GnpbQUC2XhDrqU=";
   };
 
   outputs = [ "out" ] ++ lib.optional withManual "doc";

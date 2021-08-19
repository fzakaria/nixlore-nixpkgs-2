From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Drop xdg-open stuff from default.nix as it is overriden from src-still
Date: Thu, 19 Aug 2021 09:01:25 +0000
Message-ID: <134776.patch.7efb6066ac9a@nixpkgs.nixlore.dev>
In-Reply-To: <134776@nixpkgs.nixlore.dev>
References: <134776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134776/commits/7efb6066ac9a569342f937248e939822c142c3ea
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 1c5327ebc6ce..53f30dfa0475 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -63,8 +63,6 @@ in (mkDrv rec {
     "-fno-visibility-inlines-hidden" # https://bugs.documentfoundation.org/show_bug.cgi?id=78174#c10
   ];
 
-  patches = [ ./xdg-open-brief.patch ];
-
   tarballPath = "external/tarballs";
 
   postUnpack = ''
@@ -92,9 +90,6 @@ in (mkDrv rec {
     libs = list:
       lib.concatMapStringsSep " " (e: "-L${lib.getLib e}/lib") list;
   in ''
-    substituteInPlace shell/source/unix/exec/shellexec.cxx \
-      --replace /usr/bin/xdg-open ${if kdeIntegration then "kde-open5" else "xdg-open"}
-
     # configure checks for header 'gpgme++/gpgmepp_version.h',
     # and if it is found (no matter where) uses a hardcoded path
     # in what presumably is an effort to make it possible to write

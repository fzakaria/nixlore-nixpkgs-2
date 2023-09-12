From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] Switch git back to glibc iconv on linux
Date: Tue, 12 Sep 2023 18:30:07 +0000
Message-ID: <254801.patch.76d80708284b@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/76d80708284b03b154f9ddbe85369529a8373b54
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index ad18183acc03..8355015f51ec 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -3,7 +3,7 @@
 , gnugrep, gnused, gawk, coreutils, findutils # needed at runtime by git-filter-branch etc
 , openssh, pcre2, bash
 , asciidoc, texinfo, xmlto, docbook2x, docbook_xsl, docbook_xml_dtd_45
-, libxslt, tcl, tk, makeWrapper, libiconvReal
+, libxslt, tcl, tk, makeWrapper, libiconvReal, libiconv, iconv
 , svnSupport ? false, subversionClient, perlLibs, smtpPerlLibs
 , perlSupport ? stdenv.buildPlatform == stdenv.hostPlatform
 , nlsSupport ? true
@@ -20,7 +20,7 @@
 , gzip # needed at runtime by gitweb.cgi
 , withSsh ? false
 , sysctl
-, doInstallCheck ? false  # Fails with FreeBSD changes, TODO: @artemist @rhelmot
+, doInstallCheck ? true
 , tests
 }:
 
@@ -79,7 +79,9 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withManual [ asciidoc texinfo xmlto docbook2x
          docbook_xsl docbook_xml_dtd_45 libxslt ];
   buildInputs = lib.optionals doInstallCheck [ findutils ]
-    ++ [ curl openssl zlib expat cpio libiconvReal (lib.getBin libiconvReal) bash ]
+    ++ [ curl openssl zlib expat cpio bash ]
+    ++ lib.optionals (!stdenv.isFreeBSD) [ libiconv iconv ]
+    ++ lib.optionals (stdenv.isFreeBSD) [ (lib.getLib libiconvReal) (lib.getBin libiconvReal) ]
     ++ lib.optionals perlSupport [ perlPackages.perl ]
     ++ lib.optionals guiSupport [tcl tk]
     ++ lib.optionals withpcre2 [ pcre2 ]

From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_tor-browser-bundle-bin:_10.0.5_=E2=86=92_10.0.7?=
Date: Wed, 23 Dec 2020 02:00:05 +0000
Message-ID: <107437.patch.ed080d458117@nixpkgs.nixlore.dev>
In-Reply-To: <107437@nixpkgs.nixlore.dev>
References: <107437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107437/commits/ed080d45811789139785cf7d0f8f08ebc68698f2
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://blog.torproject.org/new-release-tor-browser-1007

Per https://www.mozilla.org/en-US/security/advisories/mfsa2020-55/ , this fixes:
  CVE-2020-16042: Operations on a BigInt could have caused uninitialized
  CVE-2020-26971: Heap buffer overflow in WebGL
  CVE-2020-26973: CSS Sanitizer performed incorrect sanitization
  CVE-2020-26974: Incorrect cast of StyleGenericFlexBasis resulted in a
  CVE-2020-26978: Internal network hosts could have been probed by a
  CVE-2020-35111: The proxy.onRequest API did not catch view-source URLs
  CVE-2020-35112: Opening an extension-less download may have
  CVE-2020-35113: Memory safety bugs fixed in Firefox 84 and Firefox ESR
---
 .../networking/browsers/tor-browser-bundle-bin/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index 222b1b5b767c..ab8a21c5b71b 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -91,19 +91,19 @@ let
   fteLibPath = makeLibraryPath [ stdenv.cc.cc gmp ];
 
   # Upstream source
-  version = "10.0.5";
+  version = "10.0.7";
 
   lang = "en-US";
 
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz";
-      sha256 = "1cxh39x69m4lgqin5k5p67gs9g26w7cnlbdpjqi8dw47y0bpr9xw";
+      sha256 = "1phqsdf9lav0s111chlgyh4xiq2rm5zcxbx676i9711lkmc5l053";
     };
 
     i686-linux = fetchurl {
       url = "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux32-${version}_${lang}.tar.xz";
-      sha256 = "1cyg5ic7mrj6x1gxw5w609933d9ripa5b5gxyqnvnxfa23dkh608";
+      sha256 = "1nkppwdcjbrx8nh3d6qvvkgd5by6ja5ckjgpbkhavyy2pqlxyqk8";
     };
   };
 in

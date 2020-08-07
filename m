From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] joypixels: Mark license as unfree
Date: Fri, 07 Aug 2020 20:20:21 +0000
Message-ID: <94892.patch.48128ba77fe7@nixpkgs.nixlore.dev>
In-Reply-To: <94892@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892/commits/48128ba77fe7a941c5c3b989435d373083a75061
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/joypixels/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
index f4df27c70aa1..c32611962541 100644
--- a/pkgs/data/fonts/joypixels/default.nix
+++ b/pkgs/data/fonts/joypixels/default.nix
@@ -24,12 +24,14 @@ let inherit (stdenv.hostPlatform.parsed) kernel;
       spdxId = "LicenseRef-JoyPixels-Free-6.0";
       fullName = "JoyPixels Free License Agreement 6.0";
       url = "https://cdn.joypixels.com/distributions/${systemTag}/license/free-license.pdf";
+      free = false;
     };
 
     joypixels-license-appendix = with systemSpecific; {
       spdxId = "LicenseRef-JoyPixels-NixOS-Appendix";
       fullName = "JoyPixels ${capitalized} License Appendix";
       url = "https://cdn.joypixels.com/distributions/${systemTag}/appendix/joypixels-license-appendix.pdf";
+      free = false;
     };
 
 in
@@ -80,6 +82,7 @@ stdenv.mkDerivation rec {
         fullName = "${free-license.fullName} with ${appendix.fullName}";
         url = free-license.url;
         appendixUrl = appendix.url;
+        free = false;
       };
     maintainers = with maintainers; [ toonn jtojnar ];
   };

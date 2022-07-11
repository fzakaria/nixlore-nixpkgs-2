From: "Alex Griffin" <a@ajgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] darkman: Apply formatting suggestions
Date: Mon, 11 Jul 2022 21:33:21 +0000
Message-ID: <181164.patch.f8f58a16dbfe@nixpkgs.nixlore.dev>
In-Reply-To: <181164@nixpkgs.nixlore.dev>
References: <181164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181164/commits/f8f58a16dbfe8e0ab1dec2815d353c6948f707fc
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/darkman/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
index d529b4597acb..a6c32d2ba89f 100644
--- a/pkgs/applications/misc/darkman/default.nix
+++ b/pkgs/applications/misc/darkman/default.nix
@@ -3,7 +3,6 @@
 buildGoModule rec {
   pname = "darkman";
   version = "1.3.1";
-  nativeBuildInputs = [ scdoc ];
 
   src = fetchFromGitLab {
     owner = "WhyNotHugo";
@@ -14,6 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = "09rjqw6v1jaf0mhmycw9mcay9q0y1fya2azj8216gdgkl48ics08";
 
+  nativeBuildInputs = [ scdoc ];
+
   postPatch = ''
     substituteInPlace darkman.service \
       --replace "/usr/bin/darkman" "$out/bin/darkman"
@@ -40,8 +41,7 @@ buildGoModule rec {
   };
 
   meta = with lib; {
-    description =
-      "Framework for dark-mode and light-mode transitions on Linux desktop";
+    description = "Framework for dark-mode and light-mode transitions on Linux desktop";
     homepage = "https://gitlab.com/WhyNotHugo/darkman";
     license = licenses.isc;
     maintainers = [ maintainers.ajgrf ];

From: "David Lahm" <david@klinger-lahm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ucblogo: meta-info, changed name to pname
Date: Tue, 06 Dec 2022 07:59:56 +0000
Message-ID: <204748.patch.850426a1cf9f@nixpkgs.nixlore.dev>
In-Reply-To: <204748@nixpkgs.nixlore.dev>
References: <204748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204748/commits/850426a1cf9f3e51f68a89b275c6d359f1557ed5
X-GitHub-Login: hllizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ucblogo/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ucblogo/default.nix b/pkgs/development/interpreters/ucblogo/default.nix
index 2e7f163665ba..caecfbc055fe 100644
--- a/pkgs/development/interpreters/ucblogo/default.nix
+++ b/pkgs/development/interpreters/ucblogo/default.nix
@@ -11,7 +11,7 @@
 ,       lib
 }:
 stdenv.mkDerivation {
-  name = "ucblogo";
+  pname = "ucblogo";
   version = "6.2.2";
   src = fetchTarball {
     url = "https://github.com/jrincayc/ucblogo-code/archive/refs/tags/version_6.2.2.zip";
@@ -29,6 +29,10 @@ stdenv.mkDerivation {
         wrapGAppsHook
       ];
   meta = with lib; {
+      description = "Berkeley Logo interpreter";
       maintainers = with maintainers; [hllizi];
+      license = lib.licenses.gpl3 ;
+      platforms = lib.platforms.linux;
+      homepage = "https://people.eecs.berkeley.edu/~bh/logo.html";
     };
 }

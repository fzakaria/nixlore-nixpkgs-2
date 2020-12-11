From: "Reed" <mrnitsuj1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofimoji: unbreak
Date: Fri, 11 Dec 2020 06:42:41 +0000
Message-ID: <106636.patch.dbd7c0fa1186@nixpkgs.nixlore.dev>
In-Reply-To: <106636@nixpkgs.nixlore.dev>
References: <106636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106636/commits/dbd7c0fa1186fbadcf64cdbd2e731c7bc21388ab
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofimoji/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofimoji/default.nix b/pkgs/applications/misc/rofimoji/default.nix
index b76b1d6d21ee..ed97c17bfd93 100644
--- a/pkgs/applications/misc/rofimoji/default.nix
+++ b/pkgs/applications/misc/rofimoji/default.nix
@@ -33,7 +33,10 @@ buildPythonApplication rec {
 
   # The 'extractors' sub-module is used for development
   # and has additional dependencies.
-  postPatch = "rm -rf extractors";
+  postPatch = ''
+    rm -rf extractors
+    substituteInPlace setup.py --replace 'pyxdg==0.26' 'pyxdg'
+  '';
 
   meta = with lib; {
     description = "A simple emoji and character picker for rofi";

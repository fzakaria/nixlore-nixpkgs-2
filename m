From: "Erik Nolf" <enlf@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] - Add wrapGAppsHook. Prevents crash issue 16285.
Date: Tue, 22 Aug 2023 17:58:01 +0000
Message-ID: <250800.patch.075e0bd82400@nixpkgs.nixlore.dev>
In-Reply-To: <250800@nixpkgs.nixlore.dev>
References: <250800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250800/commits/075e0bd82400923c1177f8ee460a06e30faedb35
X-GitHub-Login: enlf-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/medicine/xmedcon/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
index 5a0f3877cdbf4..aaff6bb477238 100644
--- a/pkgs/applications/science/medicine/xmedcon/default.nix
+++ b/pkgs/applications/science/medicine/xmedcon/default.nix
@@ -6,6 +6,7 @@
 , pkg-config
 , libpng
 , zlib
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
 
   meta = with lib; {
     description = "An open source toolkit for medical image conversion ";

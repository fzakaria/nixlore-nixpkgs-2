From: "Erik Nolf" <enlf@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] - Include path to schemas within a shell.
Date: Tue, 22 Aug 2023 17:58:03 +0000
Message-ID: <250800.patch.5c3aff01aca2@nixpkgs.nixlore.dev>
In-Reply-To: <250800@nixpkgs.nixlore.dev>
References: <250800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250800/commits/5c3aff01aca2acedde590b7e93c0a342f9bdd64e
X-GitHub-Login: enlf-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/medicine/xmedcon/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
index b09183f71b960..cc8575d9619b4 100644
--- a/pkgs/applications/science/medicine/xmedcon/default.nix
+++ b/pkgs/applications/science/medicine/xmedcon/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config wrapGAppsHook ];
 
+  shellHook = ''
+    export XDG_DATA_DIRS="$GSETTINGS_SCHEMAS_PATH"
+  '';
+
   meta = with lib; {
     description = "An open source toolkit for medical image conversion ";
     homepage = "https://xmedcon.sourceforge.net/";

From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] musikcube: fix rpath for musikcube
Date: Mon, 25 Jul 2022 21:15:25 +0000
Message-ID: <182867.patch.e44ef9d7eee4@nixpkgs.nixlore.dev>
In-Reply-To: <182867@nixpkgs.nixlore.dev>
References: <182867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182867/commits/e44ef9d7eee4b5abdf1f64976d63c515d2c4b57e
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musikcube/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
index 273b62401e87..81569722b88f 100644
--- a/pkgs/applications/audio/musikcube/default.nix
+++ b/pkgs/applications/audio/musikcube/default.nix
@@ -76,6 +76,11 @@ stdenv.mkDerivation rec {
     "-DDISABLE_STRIP=true"
   ];
 
+  postFixup = if stdenv.hostPlatform.isDarwin then ''
+    install_name_tool -add_rpath $out/share/${pname} $out/share//${pname}/${pname}
+    install_name_tool -add_rpath $out/share/${pname} $out/share//${pname}/${pname}d
+  '' else "";
+
   meta = with lib; {
     description = "A fully functional terminal-based music player, library, and streaming audio server";
     homepage = "https://musikcube.com/";

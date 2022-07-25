From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Address PR feedback
Date: Mon, 25 Jul 2022 21:15:26 +0000
Message-ID: <182867.patch.2a57a34e41ce@nixpkgs.nixlore.dev>
In-Reply-To: <182867@nixpkgs.nixlore.dev>
References: <182867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182867/commits/2a57a34e41ce5ae7a215fd82dec8c3104640e479
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musikcube/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
index 81569722b88f..b19e22eeeba4 100644
--- a/pkgs/applications/audio/musikcube/default.nix
+++ b/pkgs/applications/audio/musikcube/default.nix
@@ -76,10 +76,10 @@ stdenv.mkDerivation rec {
     "-DDISABLE_STRIP=true"
   ];
 
-  postFixup = if stdenv.hostPlatform.isDarwin then ''
-    install_name_tool -add_rpath $out/share/${pname} $out/share//${pname}/${pname}
-    install_name_tool -add_rpath $out/share/${pname} $out/share//${pname}/${pname}d
-  '' else "";
+  postFixup = lib.optionals stdenv.isDarwin ''
+    install_name_tool -add_rpath $out/share/${pname} $out/share/${pname}/${pname}
+    install_name_tool -add_rpath $out/share/${pname} $out/share/${pname}/${pname}d
+  '';
 
   meta = with lib; {
     description = "A fully functional terminal-based music player, library, and streaming audio server";

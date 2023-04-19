From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] asterisk: drop pjsip 2.12 and patches, no longer used
Date: Wed, 19 Apr 2023 10:29:31 +0000
Message-ID: <227039.patch.44a4afba11fb@nixpkgs.nixlore.dev>
In-Reply-To: <227039@nixpkgs.nixlore.dev>
References: <227039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227039/commits/44a4afba11fba6f636a1566e022de2d92ba0ae3d
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/asterisk/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index bf8e2ed740f6..c49e5696a676 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -199,7 +199,8 @@ let
     exec ${updateScript_python}/bin/python ${toString ./update.py}
   '';
 
-in {
+in
+{
   # Supported releases (as of 2023-04-19).
   # v16 and v19 have been dropped because they go EOL before the NixOS 23.11 release.
   # Source: https://wiki.asterisk.org/wiki/display/AST/Asterisk+Versions
@@ -214,7 +215,7 @@ in {
   asterisk-lts = versions.asterisk_18;
   asterisk-stable = versions.asterisk_20;
   asterisk = versions.asterisk_20.overrideAttrs (o: {
-    passthru = (o.passthru or {}) // { inherit updateScript; };
+    passthru = (o.passthru or { }) // { inherit updateScript; };
   });
 
 } // versions

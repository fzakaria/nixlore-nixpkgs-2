From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calcurse: include oauth2client package
Date: Wed, 03 Feb 2021 12:51:44 +0000
Message-ID: <111747.patch.9717d021214d@nixpkgs.nixlore.dev>
In-Reply-To: <111747@nixpkgs.nixlore.dev>
References: <111747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111747/commits/9717d021214d84c3c34ac9fc2f68cab158abf396
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `oauth2client` is required for the `calcurse-caldav` program to
e.g. connect to Google Calendar with OAuth2
---
 pkgs/applications/misc/calcurse/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/calcurse/default.nix b/pkgs/applications/misc/calcurse/default.nix
index ba8edb2baa50..8a83c593986a 100644
--- a/pkgs/applications/misc/calcurse/default.nix
+++ b/pkgs/applications/misc/calcurse/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     patchShebangs .
-    buildPythonPath ${python3Packages.httplib2}
+    buildPythonPath "${python3Packages.httplib2} ${python3Packages.oauth2client}"
     patchPythonScript $out/bin/calcurse-caldav
   '';
 

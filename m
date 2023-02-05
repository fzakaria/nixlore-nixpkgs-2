From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gridtracker: add passthru update script
Date: Sun, 05 Feb 2023 08:41:24 +0000
Message-ID: <214704.patch.0ac117735750@nixpkgs.nixlore.dev>
In-Reply-To: <214704@nixpkgs.nixlore.dev>
References: <214704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214704/commits/0ac1177357506a5732069de1c9e4a22a4281cb12
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gridtracker/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/radio/gridtracker/default.nix b/pkgs/applications/radio/gridtracker/default.nix
index cfb1f367ad80..d95f3edef9b0 100644
--- a/pkgs/applications/radio/gridtracker/default.nix
+++ b/pkgs/applications/radio/gridtracker/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitLab
+, nix-update-script
 , nwjs
 }:
 
@@ -27,6 +28,8 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "DESTDIR=$(out)" "NO_DIST_INSTALL=1" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "An amateur radio companion to WSJT-X or JTDX";
     longDescription = ''

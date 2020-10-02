From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] f/vlc: change name for library only version
Date: Fri, 02 Oct 2020 01:02:41 +0000
Message-ID: <99346.patch.9241624667eb@nixpkgs.nixlore.dev>
In-Reply-To: <99346@nixpkgs.nixlore.dev>
References: <99346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99346/commits/9241624667eb2aef69db6cc436daa9f9deade2d7
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vlc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index 965a5ff32530..c1ca64211167 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -24,7 +24,7 @@ with stdenv.lib;
 assert (withQt5 -> qtbase != null && qtsvg != null && qtx11extras != null && wrapQtAppsHook != null);
 
 stdenv.mkDerivation rec {
-  pname = "vlc";
+  pname = "${optionalString onlyLibVLC "lib"}vlc";
   version = "3.0.11.1";
 
   src = fetchurl {

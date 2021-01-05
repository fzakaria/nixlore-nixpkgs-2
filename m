From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamviewer: fix desktop file
Date: Tue, 05 Jan 2021 03:25:18 +0000
Message-ID: <108448.patch.265fd7bce2c1@nixpkgs.nixlore.dev>
In-Reply-To: <108448@nixpkgs.nixlore.dev>
References: <108448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108448/commits/265fd7bce2c119eba6a613bbd9eaf1c49e86e64c
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/teamviewer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 9c3ed826a2d5..14a3d1d12bf6 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -50,6 +50,7 @@ mkDerivation rec {
     wrapProgram $out/share/teamviewer/tv_bin/TeamViewer --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libXrandr libX11 ]}"
     wrapProgram $out/share/teamviewer/tv_bin/TeamViewer_Desktop --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [libXrandr libX11 libXext libXdamage libXtst libSM libXfixes ]}"
 
+    wrapQtApp $out/share/teamviewer/tv_bin/script/teamviewer
     wrapQtApp $out/bin/teamviewer
   '';
 

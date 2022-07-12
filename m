From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] onlyoffice-documentserver: remove refernce to deb file
Date: Tue, 12 Jul 2022 19:01:55 +0000
Message-ID: <181258.patch.38461d1034e7@nixpkgs.nixlore.dev>
In-Reply-To: <181258@nixpkgs.nixlore.dev>
References: <181258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181258/commits/38461d1034e7b1a72dd4e44f8eb4d6a400d1efd6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/onlyoffice-documentserver/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
index 9f8a7ba8c7ed..703eaecf6016 100644
--- a/pkgs/servers/onlyoffice-documentserver/default.nix
+++ b/pkgs/servers/onlyoffice-documentserver/default.nix
@@ -24,9 +24,7 @@ let
 
     preferLocalBuild = true;
 
-    unpackPhase = ''
-      dpkg -x $src .
-    '';
+    unpackCmd = "dpkg -x $curSrc source";
 
     nativeBuildInputs = [
       dpkg

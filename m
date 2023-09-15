From: "Sebastien Iooss" <archimist.linux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerfile-language-server-nodejs: fix build
Date: Fri, 15 Sep 2023 09:25:38 +0000
Message-ID: <255259.patch.206cae879f0c@nixpkgs.nixlore.dev>
In-Reply-To: <255259@nixpkgs.nixlore.dev>
References: <255259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255259/commits/206cae879f0c944f4bae21a4230b5abb65dcbc40
X-GitHub-Login: Net-Mist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dockerfile-language-server-nodejs/default.nix           | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/language-servers/dockerfile-language-server-nodejs/default.nix b/pkgs/development/tools/language-servers/dockerfile-language-server-nodejs/default.nix
index 899efd605e20..67d996319b18 100644
--- a/pkgs/development/tools/language-servers/dockerfile-language-server-nodejs/default.nix
+++ b/pkgs/development/tools/language-servers/dockerfile-language-server-nodejs/default.nix
@@ -14,6 +14,10 @@ buildNpmPackage rec {
     hash = "sha256-uwwwF1eMoSA2C5h56BBllTZW8zRHueNeVwhwtycrNfA=";
   };
 
+  preBuild = ''
+    npm run prepublishOnly
+  '';
+
   npmDepsHash = "sha256-lI+tkUBR0rmWcU57jU0y7XaMK3JADNU7fcbCxMmz/7s=";
 
   meta = {
@@ -22,6 +26,6 @@ buildNpmPackage rec {
     homepage = "https://github.com/rcjsuen/dockerfile-language-server-nodejs";
     license = lib.licenses.mit;
     mainProgram = "docker-langserver";
-    maintainers = with lib.maintainers; [ rvolosatovs ];
+    maintainers = with lib.maintainers; [ rvolosatovs net-mist ];
   };
 }

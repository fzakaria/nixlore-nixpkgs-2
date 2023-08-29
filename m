From: "laura" <laurailway.git@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freetube: changed electron version to _22
Date: Tue, 29 Aug 2023 01:22:55 +0000
Message-ID: <252061.patch.116205a3274e@nixpkgs.nixlore.dev>
In-Reply-To: <252061@nixpkgs.nixlore.dev>
References: <252061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252061/commits/116205a3274e3c34d9d28bf2def72a283e16f848
X-GitHub-Login: LAURAilway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron changed to fix https://github.com/FreeTubeApp/FreeTube/issues/3953#issue-1868288184
---
 pkgs/applications/video/freetube/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
index 047b1bca94bd2..82bcb8c856688 100644
--- a/pkgs/applications/video/freetube/default.nix
+++ b/pkgs/applications/video/freetube/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  # Electron version is set to 22 in order to match upstream
   postFixup = ''
     makeWrapper ${electron_22}/bin/electron $out/bin/${pname} \
       --add-flags $out/share/${pname}/resources/app.asar

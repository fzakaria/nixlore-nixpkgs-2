From: "Matt Whiteley" <mattwhiteley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Don't duplicate `installPhase` on both Darwin platforms.
Date: Wed, 30 Mar 2022 14:57:09 +0000
Message-ID: <166428.patch.aef5702d2bf2@nixpkgs.nixlore.dev>
In-Reply-To: <166428@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428/commits/aef5702d2bf2b4ed8e56cc42260e586fd5f82285
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/zoom-us/default.nix          | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
index b98cbe37f628..02a8dc17f3f3 100644
--- a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
@@ -103,27 +103,18 @@ stdenv.mkDerivation rec {
     cpio
   ];
 
-  installPhase = {
-  aarch64-darwin = ''
+  installPhase = if stdenv.isDarwin then ''
     runHook preInstall
     mkdir -p $out/Applications/zoom.us.app
     cp -R . $out/Applications/zoom.us.app
     runHook postInstall
-  '';
-  x86_64-darwin = ''
-    runHook preInstall
-    mkdir -p $out/Applications/zoom.us.app
-    cp -R . $out/Applications/zoom.us.app
-    runHook postInstall
-  '';
-  x86_64-linux = ''
+  '' else ''
     runHook preInstall
     mkdir $out
     tar -C $out -xf $src
     mv $out/usr/* $out/
     runHook postInstall
   '';
-  }.${stdenv.hostPlatform.system};
 
   postFixup = lib.optionalString stdenv.isLinux ''
     # Desktop File

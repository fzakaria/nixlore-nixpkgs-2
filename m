From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wiki-js: use `installPhase` & get rid of `buildCommand`
Date: Thu, 18 Mar 2021 11:44:20 +0000
Message-ID: <116738.patch.f3f1e1602777@nixpkgs.nixlore.dev>
In-Reply-To: <116738@nixpkgs.nixlore.dev>
References: <116738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116738/commits/f3f1e1602777c7fb25101faf35279e13bf9fa9b6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change it's also possible to override and add custom patches.
---
 pkgs/servers/web-apps/wiki-js/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wiki-js/default.nix b/pkgs/servers/web-apps/wiki-js/default.nix
index 7e1117e660ff..705c4989e074 100644
--- a/pkgs/servers/web-apps/wiki-js/default.nix
+++ b/pkgs/servers/web-apps/wiki-js/default.nix
@@ -9,9 +9,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-lEHelZTFZxcds7t3TCMcd9b3rKdml54A0/V7gcQIyPA=";
   };
 
-  buildCommand = ''
+  sourceRoot = ".";
+
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
     mkdir $out
-    tar xzvf $src -C $out
+    cp -r . $out
+
+    runHook postInstall
   '';
 
   passthru.tests = { inherit (nixosTests) wiki-js; };

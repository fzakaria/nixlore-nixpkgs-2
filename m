From: "thyol" <thyol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] protonmail-bridge: add missing phase hooks
Date: Sat, 27 Mar 2021 17:27:04 +0000
Message-ID: <117814.patch.5815aea0d3f4@nixpkgs.nixlore.dev>
In-Reply-To: <117814@nixpkgs.nixlore.dev>
References: <117814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117814/commits/5815aea0d3f4f24276432f4c85aae56ff561e9e1
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/protonmail-bridge/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
index 85c9f4883e42..2e098a3eefa7 100644
--- a/pkgs/applications/networking/protonmail-bridge/default.nix
+++ b/pkgs/applications/networking/protonmail-bridge/default.nix
@@ -18,12 +18,20 @@ buildGoModule rec {
   buildInputs = [ libsecret ];
 
   buildPhase = ''
+    runHook preBuild
+
     patchShebangs ./utils/
     make BUILD_TIME= build-nogui
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm555 proton-bridge $out/bin/protonmail-bridge
+
+    runHook postInstall
   '';
 
   meta = with lib; {

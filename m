From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/33] change makeWrapper
Date: Wed, 18 May 2022 03:20:21 +0000
Message-ID: <173452.patch.5a2a0cfc24f2@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/5a2a0cfc24f2cfffe25bf69bae60f79a63c1f309
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change makeWrapper
---
 pkgs/development/interpreters/clojure/nbb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index b32419366376..5892eeb10b56 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     makeWrapper '${nodejs}/bin/node' "$out/bin/nbb" \
-    --add-flags "$out/lib/node_modules/nbb/lib/nbb_main.js"
+    --add-flags "$out/lib/nbb_main.js"
 
     runHook postInstall
   '';

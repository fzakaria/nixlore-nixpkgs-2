From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/53] haskellPackages.json-to-haskell: skip ordering dependent tests
Date: Tue, 21 Dec 2021 14:29:08 +0000
Message-ID: <151578.patch.4821b61a701b@nixpkgs.nixlore.dev>
In-Reply-To: <151578@nixpkgs.nixlore.dev>
References: <151578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151578/commits/4821b61a701bfeda777a0372ea7a9fac4aea71d1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4d0c43c81ff8..241f5b9cf0f7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2186,5 +2186,11 @@ self: super: {
       "--skip" "/Geo/Hexable/Encodes a linestring/"
     ] ++ drv.testFlags or [];
   }) super.haskell-postgis;
+  # https://github.com/ChrisPenner/json-to-haskell/issues/5
+  json-to-haskell = overrideCabal (drv: {
+    testFlags = [
+      "--match" "/should sanitize weird field and record names/"
+    ] ++ drv.testFlags or [];
+  }) super.json-to-haskell;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super

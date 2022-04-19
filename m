From: "Xiami" <i@f2light.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zookeeper: Expose jre for nixos modules
Date: Tue, 19 Apr 2022 11:20:35 +0000
Message-ID: <169310.patch.4978685d9e58@nixpkgs.nixlore.dev>
In-Reply-To: <169310@nixpkgs.nixlore.dev>
References: <169310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169310/commits/4978685d9e585bdb44d6ada8fb5b7814b659fa7e
X-GitHub-Login: Xiami2012
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/zookeeper/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/zookeeper/default.nix b/pkgs/servers/zookeeper/default.nix
index f00c749557f1..41603da33be3 100644
--- a/pkgs/servers/zookeeper/default.nix
+++ b/pkgs/servers/zookeeper/default.nix
@@ -37,8 +37,11 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.tests = {
-    nixos = nixosTests.zookeeper;
+  passthru = {
+    tests = {
+      nixos = nixosTests.zookeeper;
+    };
+    inherit jre;
   };
 
   meta = with lib; {

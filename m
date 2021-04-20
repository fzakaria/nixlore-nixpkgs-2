From: "Daniel Hutzley" <endergeryt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix: move the systems variable into lib.systems
Date: Tue, 20 Apr 2021 00:27:53 +0000
Message-ID: <119913.patch.1f8682c87497@nixpkgs.nixlore.dev>
In-Reply-To: <119913@nixpkgs.nixlore.dev>
References: <119913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119913/commits/1f8682c874975105a7f7157f72ca4fe2152a7bb5
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix               | 9 +--------
 lib/systems/doubles.nix | 1 +
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/flake.nix b/flake.nix
index 537f91ee5e71..33a69e1b5c91 100644
--- a/flake.nix
+++ b/flake.nix
@@ -11,14 +11,7 @@
 
       lib = import ./lib;
 
-      systems = [
-        "x86_64-linux"
-        "i686-linux"
-        "x86_64-darwin"
-        "aarch64-linux"
-        "armv6l-linux"
-        "armv7l-linux"
-      ];
+      systems = lib.systems.doubles.flakePlatforms;
 
       forAllSystems = f: lib.genAttrs systems (system: f system);
 
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 8220bca249fb..4f0663a7ca11 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -86,5 +86,6 @@ in {
 
   embedded      = filterDoubles predicates.isNone;
 
+  flakePlatforms = ["x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" "armv6l-linux" "armv7l-linux"];
   mesaPlatforms = ["i686-linux" "x86_64-linux" "x86_64-darwin" "armv5tel-linux" "armv6l-linux" "armv7l-linux" "armv7a-linux" "aarch64-linux" "powerpc64-linux" "powerpc64le-linux"];
 }

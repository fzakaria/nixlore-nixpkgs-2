From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trillian: use go1.17 instead of the unsupported go1.15
Date: Sat, 29 Jan 2022 03:52:39 +0000
Message-ID: <157229.patch.684a4ba40206@nixpkgs.nixlore.dev>
In-Reply-To: <157229@nixpkgs.nixlore.dev>
References: <157229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157229/commits/684a4ba40206435c192284f823c83dbb16715ce2
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this originally was broken with go1.15, but 1.4.0 works
with go1.17.

I tested and there are no go module changes (which lines up with the
go.mod version being 1.13 so nothing has changed in the deps).
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ad79491f458..3211552ea143 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20230,7 +20230,7 @@ with pkgs;
   triehash = callPackage ../tools/misc/triehash { };
 
   trillian = callPackage ../tools/misc/trillian {
-    buildGoModule = buildGo115Module;
+    buildGoModule = buildGo117Module;
   };
 
   twolame = callPackage ../development/libraries/twolame { };

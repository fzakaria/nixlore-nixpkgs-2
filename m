From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib.mkRenamedOptionModuleWith: Remove warnWhenRead
Date: Wed, 09 Mar 2022 14:04:54 +0000
Message-ID: <163451.patch.1eb627c4cf62@nixpkgs.nixlore.dev>
In-Reply-To: <163451@nixpkgs.nixlore.dev>
References: <163451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163451/commits/1eb627c4cf62f50b647d2bf287d1ea97e326539f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's keep things simple and not poke holes in the
improved migration process.
---
 lib/modules.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 0c9c88d2b613..093a901ff3d6 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -916,19 +916,11 @@ rec {
     */
     sinceRelease,
 
-    /*
-      Options intended for reading by user modules/configuration should set this
-      to false.
-
-      Usually the user modules don't read the option and we want to hold nixpkgs
-      itself to a high standard immediately.
-      */
-    warnWhenRead ? true
   }: doRename {
     inherit from to;
     visible = false;
     warn = lib.isInOldestRelease sinceRelease;
-    use = lib.warnIf (warnWhenRead || lib.isInOldestRelease sinceRelease)
+    use = lib.warnIf (lib.isInOldestRelease sinceRelease)
       "Obsolete option `${showOption from}' is used. It was renamed to `${showOption to}'.";
   };
 

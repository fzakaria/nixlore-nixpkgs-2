From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: remove error for invalid node names
Date: Mon, 20 Dec 2021 22:32:03 +0000
Message-ID: <151470.patch.4ee1798991a8@nixpkgs.nixlore.dev>
In-Reply-To: <151470@nixpkgs.nixlore.dev>
References: <151470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151470/commits/4ee1798991a8264ce87b8842e1a4f323f29ea00f
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problematic code was removed in commit b0fc9da879812e47c1ed3438fb0fd51db00a3494,
so we no longer need to error early when encountering what were invalid node names
---
 nixos/lib/testing-python.nix | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 365e22714573..b4bc3cee6805 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -86,13 +86,6 @@ rec {
         nodesList = map (c: c.config.system.name) (lib.attrValues nodes);
       in nodesList ++ lib.optional (lib.length nodesList == 1) "machine";
 
-      # TODO: This is an implementation error and needs fixing
-      # the testing famework cannot legitimately restrict hostnames further
-      # beyond RFC1035
-      invalidNodeNames = lib.filter
-        (node: builtins.match "^[A-z_]([A-z0-9_]+)?$" node == null)
-        nodeHostNames;
-
       testScript' =
         # Call the test script with the computed nodes.
         if lib.isFunction testScript
@@ -100,16 +93,7 @@ rec {
         else testScript;
 
     in
-    if lib.length invalidNodeNames > 0 then
-      throw ''
-        Cannot create machines out of (${lib.concatStringsSep ", " invalidNodeNames})!
-        All machines are referenced as python variables in the testing framework which will break the
-        script when special characters are used.
-
-        This is an IMPLEMENTATION ERROR and needs to be fixed. Meanwhile,
-        please stick to alphanumeric chars and underscores as separation.
-      ''
-    else lib.warnIf skipLint "Linting is disabled" (runCommand testDriverName
+    lib.warnIf skipLint "Linting is disabled" (runCommand testDriverName
       {
         inherit testName;
         nativeBuildInputs = [ makeWrapper ];

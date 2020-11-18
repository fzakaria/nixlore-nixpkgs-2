From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: Respect nixpkgs Python package overrides
Date: Wed, 18 Nov 2020 12:59:42 +0000
Message-ID: <104161.patch.59b0d4db9c86@nixpkgs.nixlore.dev>
In-Reply-To: <104161@nixpkgs.nixlore.dev>
References: <104161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104161/commits/59b0d4db9c863cc4a0c557a147e11a591ddc1cd7
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 018cf82b961b..0255924383ad 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -45,10 +45,14 @@ let
       });
     };
 
-  py = python3.override {
-    # Put packageOverrides at the start so they are applied after defaultOverrides
-    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) ([ packageOverrides ] ++ defaultOverrides);
-  };
+  py = python3.override(oa: {
+    # Put packageOverrides at the start so they are applied after
+    # defaultOverrides and upstream overrides
+    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) (
+      [ packageOverrides ]
+      ++ defaultOverrides
+      ++ (lib.optional (oa ? packageOverrides) oa.packageOverrides));
+  });
 
   componentPackages = import ./component-packages.nix;
 

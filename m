From: =?utf-8?q?Dominik_Xaver_H=C3=B6rl?= <hoe.dom@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/lib: add utility to check for referenced shells in a nixos config
Date: Sun, 24 Oct 2021 12:02:34 +0000
Message-ID: <142737.patch.3b0f110c5d22@nixpkgs.nixlore.dev>
In-Reply-To: <142737@nixpkgs.nixlore.dev>
References: <142737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142737/commits/3b0f110c5d22224f0c55bff78e3ff3fa55f3b8e6
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/utils.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 439b627dc385..9fa01733b287 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -54,6 +54,11 @@ rec {
     else
       shell;
 
+  # Check if the shellName appears as pname of a shell set in users.users of the given config
+  usedAsShell = shellName: config:
+    any (s: shellName == (s.pname or null))
+      (mapAttrsToList (_: getAttr "shell") config.users.users);
+
   /* Recurse into a list or an attrset, searching for attrs named like
      the value of the "attr" parameter, and return an attrset where the
      names are the corresponding jq path where the attrs were found and

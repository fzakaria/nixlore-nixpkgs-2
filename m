From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/tsm-client: submodule doesn't need singleton list
Date: Tue, 05 Sep 2023 13:28:46 +0000
Message-ID: <253428.patch.8b918ed8ab43@nixpkgs.nixlore.dev>
In-Reply-To: <253428@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428/commits/8b918ed8ab43d9f99b2673c0ac5c56e55ef93b25
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/tsm-client.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
index 039eab1af5532..39b69054de5da 100644
--- a/nixos/modules/programs/tsm-client.nix
+++ b/nixos/modules/programs/tsm-client.nix
@@ -168,7 +168,7 @@ let
       client system-options file "dsm.sys"
     '');
     servers = mkOption {
-      type = attrsOf (submodule [ serverOptions ]);
+      type = attrsOf (submodule serverOptions);
       default = {};
       example.mainTsmServer = {
         server = "tsmserver.company.com";

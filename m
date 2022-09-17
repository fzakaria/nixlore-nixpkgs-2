From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wiki-js: pin nodejs to v16
Date: Sat, 17 Sep 2022 16:25:57 +0000
Message-ID: <191682.patch.0e9ae6a24b7e@nixpkgs.nixlore.dev>
In-Reply-To: <191682@nixpkgs.nixlore.dev>
References: <191682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191682/commits/0e9ae6a24b7e7408cc8a756af28339545a971793
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v18 is not supported, see https://docs.requarks.io/install/requirements#nodejs

(cherry picked from commit 6b6bb7cdd37a4e0aee9d2ef873906832eb461640)
---
 nixos/modules/services/web-apps/wiki-js.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/wiki-js.nix b/nixos/modules/services/web-apps/wiki-js.nix
index 1a6259dffeef..3225755f7aba 100644
--- a/nixos/modules/services/web-apps/wiki-js.nix
+++ b/nixos/modules/services/web-apps/wiki-js.nix
@@ -130,7 +130,7 @@ in {
         WorkingDirectory = "/var/lib/${cfg.stateDirectoryName}";
         DynamicUser = true;
         PrivateTmp = true;
-        ExecStart = "${pkgs.nodejs}/bin/node ${pkgs.wiki-js}/server";
+        ExecStart = "${pkgs.nodejs-16_x}/bin/node ${pkgs.wiki-js}/server";
       };
     };
   };

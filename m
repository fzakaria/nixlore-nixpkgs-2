From: "Freakmiko" <Freakmiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix Lemmy Caddy config static path handling
Date: Wed, 16 Aug 2023 20:17:30 +0000
Message-ID: <249612.patch.14d79b92d57d@nixpkgs.nixlore.dev>
In-Reply-To: <249612@nixpkgs.nixlore.dev>
References: <249612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249612/commits/14d79b92d57d564650491876329e31e2a1a43e61
X-GitHub-Login: Freakmiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to lemmy-ui using a sub-path for the static files, the original static path handling was not sufficient
---
 nixos/modules/services/web-apps/lemmy.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
index 6dfba907fb5d..895f3a9f1b4b 100644
--- a/nixos/modules/services/web-apps/lemmy.nix
+++ b/nixos/modules/services/web-apps/lemmy.nix
@@ -160,6 +160,10 @@ in
               root * ${cfg.ui.package}/dist
               file_server
             }
+            handle_path /static/undefined/* {
+              root * ${cfg.ui.package}/dist
+              file_server
+            }
             @for_backend {
               path /api/* /pictrs/* /feeds/* /nodeinfo/*
             }

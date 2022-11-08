From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/cinnamon: switch to xdg.mime.enable
Date: Tue, 08 Nov 2022 08:34:43 +0000
Message-ID: <200167.patch.fa3008b93c25@nixpkgs.nixlore.dev>
In-Reply-To: <200167@nixpkgs.nixlore.dev>
References: <200167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200167/commits/fa3008b93c251a0f4a6dc9510b2b021676246045
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We enable this option explicitly to prevent users from accidentally
disabling it and getting a broken desktop.
---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 3d79a3b8513b..f5a03aee614f 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -167,10 +167,11 @@ in
 
         # other
         glib # for gsettings
-        shared-mime-info # for update-mime-database
         xdg-user-dirs
       ];
 
+      xdg.mime.enable = true;
+
       # Override GSettings schemas
       environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
 

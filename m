From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Apply suggestions from code review
Date: Mon, 18 Jan 2021 13:42:34 +0000
Message-ID: <109761.patch.74a9853023bf@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/74a9853023bfd0642f70d5ee7a542dcff307d977
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/modules/services/networking/nomad.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
index a6c9e796390e..3816f26fcbb0 100644
--- a/nixos/modules/services/networking/nomad.nix
+++ b/nixos/modules/services/networking/nomad.nix
@@ -49,15 +49,15 @@ in
         '';
       };
 
-      settingsFiles = mkOption {
-        type = types.listOf (types.oneOf [ types.path types.str ]);
+      extraSettingsPaths = mkOption {
+        type = types.listOf types.path;
         default = [];
         description = ''
           Additional settings files used to configure nomad. These files
           will be watched for changes.
         '';
         example = literalExample ''
-          [ "/etc/awesome.nomad.json" ]
+          [ "/etc/nomad-mutable.json" "/run/keys/nomad-with-secrets.json" ]
         '';
       };
 

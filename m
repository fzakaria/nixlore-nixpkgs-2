From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pufferpanel: remove pathDeps argument
Date: Fri, 26 May 2023 03:00:45 +0000
Message-ID: <234124.patch.406467c5cd8a@nixpkgs.nixlore.dev>
In-Reply-To: <234124@nixpkgs.nixlore.dev>
References: <234124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234124/commits/406467c5cd8a781308bfd4193db44f2eb1c5c253
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change removes pathDeps argument from pufferpanel package. It is
rather wasteful to rebuild package to change PATH environment variable.
Instead, users should create a separate wrapper derivation or set
services.pufferpanel.extraPackages in NixOS configuration.
---
 pkgs/servers/pufferpanel/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
index 662407b7cdcb..a32a127ea04a 100644
--- a/pkgs/servers/pufferpanel/default.nix
+++ b/pkgs/servers/pufferpanel/default.nix
@@ -7,7 +7,6 @@
 , makeWrapper
 , go-swag
 , nixosTests
-, pathDeps ? [ ]
 }:
 
 buildGoModule rec {
@@ -103,8 +102,7 @@ buildGoModule rec {
     makeWrapper $out/share/pufferpanel/pufferpanel $out/bin/pufferpanel \
       --set-default GIN_MODE release \
       --set-default PUFFER_PANEL_EMAIL_TEMPLATES $out/share/pufferpanel/email/emails.json \
-      --set-default PUFFER_PANEL_WEB_FILES $out/share/pufferpanel/www \
-      --prefix PATH : ${lib.escapeShellArg (lib.makeBinPath pathDeps)}
+      --set-default PUFFER_PANEL_WEB_FILES $out/share/pufferpanel/www
 
     runHook postInstall
   '';

From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/shells-environment: remove references to $EDITOR and $VISUAL
Date: Tue, 20 Oct 2020 08:07:45 +0000
Message-ID: <101127.patch.536db50104b9@nixpkgs.nixlore.dev>
In-Reply-To: <101127@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127/commits/536db50104b9656dd53466fdf601dd98bf506945
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoiding mentioning $EDITOR anywhere other than in the documentation
for users.defaults.editorCommand will help people find the option more
easily, and decrease the chances of it being overlooked.
---
 nixos/modules/config/shells-environment.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index a0a20228a742..5c9c9634eee8 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -34,7 +34,7 @@ in
 
     environment.variables = mkOption {
       default = {};
-      example = { EDITOR = "nvim"; VISUAL = "nvim"; };
+      example = { MANWIDTH = "72"; NO_COLOR = "please"; };
       description = ''
         A set of environment variables used in the global environment.
         These variables will be set on shell initialisation (e.g. in /etc/profile).

From: "Jan Vogt" <janvogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-ld: set NIX_LD as session variable
Date: Wed, 07 Jun 2023 13:27:00 +0000
Message-ID: <236455.patch.94ee5d215b6a@nixpkgs.nixlore.dev>
In-Reply-To: <236455@nixpkgs.nixlore.dev>
References: <236455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236455/commits/94ee5d215b6a59eed1ef2a6fdd696cbd0de63ca5
X-GitHub-Login: janvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to run binaries that require nix-ld outside of a shell session. E.g. via directly via SSH.

They do not need to be set as environment.variables as well, since this is done in nixos/modules/config/shells-environment.nix anyways.
---
 nixos/modules/programs/nix-ld.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nix-ld.nix b/nixos/modules/programs/nix-ld.nix
index f0c265f0e5a3..618bf0ca2767 100644
--- a/nixos/modules/programs/nix-ld.nix
+++ b/nixos/modules/programs/nix-ld.nix
@@ -59,7 +59,7 @@ in
 
     environment.pathsToLink = [ "/share/nix-ld" ];
 
-    environment.variables = {
+    environment.sessionVariables = {
       NIX_LD = toString nix-ld-so;
       NIX_LD_LIBRARY_PATH = "/run/current-system/sw/share/nix-ld/lib";
     };

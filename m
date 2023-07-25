From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] emacs: set meta.requiresBuildCanExecuteHost, stop abusing meta.broken
Date: Tue, 25 Jul 2023 06:04:19 +0000
Message-ID: <245322.patch.318fb79f10db@nixpkgs.nixlore.dev>
In-Reply-To: <245322@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322/commits/318fb79f10db1ccf7e963644b2e12aac2c5221c6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index 1ae3d5c79252..dde33396e016 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -393,6 +393,6 @@ mkDerivation (finalAttrs: (lib.optionalAttrs withNativeCompilation {
   };
 
   meta = meta // {
-    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
+    requiresBuildCanExecuteHost = true;
   };
 }))

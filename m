From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.exwm: Prefer exwm from elpa devel
Date: Thu, 22 Jun 2023 06:49:22 +0000
Message-ID: <239122.patch.a0056ef6ece8@nixpkgs.nixlore.dev>
In-Reply-To: <239122@nixpkgs.nixlore.dev>
References: <239122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239122/commits/a0056ef6ece8a6a50732b5402155a83a3b1bb462
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EXWM is not tagged very often, prefer it from elpa devel.
---
 pkgs/top-level/emacs-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index f7e614c8b3d6..3f61bc2229d0 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -100,6 +100,9 @@ in makeScope pkgs'.newScope (self: makeOverridable ({
 
     # Package specific priority overrides goes here
 
+    # EXWM is not tagged very often, prefer it from elpa devel.
+    inherit (elpaDevelPackages) exwm;
+
     # Telega uploads packages incompatible with stable tdlib to melpa
     # Prefer the one from melpa stable
     inherit (melpaStablePackages) telega;

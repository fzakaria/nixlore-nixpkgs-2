From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kauth: make polkit dependency optional
Date: Sat, 19 Feb 2022 21:28:11 +0000
Message-ID: <160954.patch.6749cba69973@nixpkgs.nixlore.dev>
In-Reply-To: <160954@nixpkgs.nixlore.dev>
References: <160954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160954/commits/6749cba6997353d3f6f30a455b1e3f29dbe4074c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds an option enablePolkit to the kauth package, to allow
disabling polkit integration.  The attr enablePolkit is understood by
one other package (tools/networking/connman); using the same name
allows to set it globally in ~/.config/nixpkgs/config.nix.
---
 pkgs/development/libraries/kde-frameworks/kauth/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kauth/default.nix b/pkgs/development/libraries/kde-frameworks/kauth/default.nix
index 630b51bf46ba..0333421abd86 100644
--- a/pkgs/development/libraries/kde-frameworks/kauth/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kauth/default.nix
@@ -1,12 +1,13 @@
 {
   mkDerivation, propagate,
   extra-cmake-modules, kcoreaddons, polkit-qt, qttools
+, enablePolkit ? true
 }:
 
 mkDerivation {
   name = "kauth";
   nativeBuildInputs = [ extra-cmake-modules ];
-  buildInputs = [ polkit-qt qttools ];
+  buildInputs = (if enablePolkit then [ polkit-qt ] else []) ++ [ qttools ];
   propagatedBuildInputs = [ kcoreaddons ];
   patches = [
     ./cmake-install-paths.patch

From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "top-level: fix nix-shell eval w/nixUnstable"
Date: Mon, 05 Oct 2020 20:28:16 +0000
Message-ID: <99657.patch.9f76b6edd14e@nixpkgs.nixlore.dev>
In-Reply-To: <99657@nixpkgs.nixlore.dev>
References: <99657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99657/commits/9f76b6edd14eefa104cb69d8ee3ab4eb158210a0
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fa6064ad86a020f52a75219bff044714f2a9ebbd.

(cherry picked from commit d91cab87b14b0d3034ecadb4665d0fe6f723acfc)
---
 pkgs/top-level/impure.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index 88440f711d36..3ba6c08a140b 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -81,7 +81,7 @@ in
 # not be passed.
 assert args ? localSystem -> !(args ? system || args ? platform);
 
-import ./. (builtins.removeAttrs args [ "system" "platform" "inNixShell" ] // {
+import ./. (builtins.removeAttrs args [ "system" "platform" ] // {
   inherit config overlays crossSystem crossOverlays;
   # Fallback: Assume we are building packages on the current (build, in GNU
   # Autotools parlance) system.

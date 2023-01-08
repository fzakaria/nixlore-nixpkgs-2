From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] aarch64: enable rebootstrap, upgrade to gcc11
Date: Sun, 08 Jan 2023 00:58:19 +0000
Message-ID: <209601.patch.12408bcf9336@nixpkgs.nixlore.dev>
In-Reply-To: <209601@nixpkgs.nixlore.dev>
References: <209601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209601/commits/12408bcf9336f7817a10953e9f0b932031f1f297
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incorporates changes from:

- https://github.com/NixOS/nixpkgs/pull/209459

Should fix:

- https://github.com/NixOS/nixpkgs/issues/108111
- https://github.com/NixOS/nixpkgs/issues/108305
- https://github.com/NixOS/nixpkgs/issues/201254

Alternative to:

- https://github.com/NixOS/nixpkgs/pull/209063
---
 pkgs/stdenv/linux/default.nix   | 10 +++++++++-
 pkgs/top-level/all-packages.nix |  1 -
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index d1d8475d0227..eb7f97ac18a3 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -58,7 +58,15 @@
 #     $ nix-tree --derivation $(nix-instantiate -A stdenv)
 { lib
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
-, rebootstrap ? false
+
+# ARMv8.0 backward compatibility (`-moutline-intrinsics`) currently
+# requires regenerating bootstrapFiles; see:
+#
+#   https://github.com/NixOS/nixpkgs/issues/108111
+#   https://github.com/NixOS/nixpkgs/pull/108200
+#   https://bugzilla.redhat.com/show_bug.cgi?id=1830472
+, rebootstrap ? localSystem.isAarch64
+
 , bootstrapFiles ?
   let table = {
     glibc = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4dc26675b41..c49af2dfcb39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14052,7 +14052,6 @@ with pkgs;
   inherit (let
       num =
         if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
-        else if (stdenv.targetPlatform.isAarch64 && stdenv.isLinux) then 9
         else 11;
       numS = toString num;
     in {

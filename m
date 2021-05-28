From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "element-desktop: set dbus default for firefox"
Date: Fri, 28 May 2021 19:29:04 +0000
Message-ID: <124794.patch.6350467e7bc7@nixpkgs.nixlore.dev>
In-Reply-To: <124794@nixpkgs.nixlore.dev>
References: <124794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124794/commits/6350467e7bc702536fdd33947c30464a7be9a3b6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit becc715b8978f9fdf973da30637bbc5fc871fcf4.

(cherry picked from commit 6377bc3662d4b7e1ad0bc2811933c73219d70b27)
---
 .../networking/instant-messengers/element/element-desktop.nix  | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index 8487b1d180f6..6642d4ca0249 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -45,8 +45,7 @@ in mkYarnPackage rec {
 
     # executable wrapper
     makeWrapper '${electron}/bin/electron' "$out/bin/${executableName}" \
-      --add-flags "$out/share/element/electron" \
-      --set-default MOZ_DBUS_REMOTE 1
+      --add-flags "$out/share/element/electron"
   '';
 
   # Do not attempt generating a tarball for element-web again.

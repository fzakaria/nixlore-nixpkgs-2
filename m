From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] virtualbox: add variant suffixes to package names
Date: Mon, 26 Oct 2026 13:10:39 +0000
Message-ID: <579213.patch.f2c872ee1b0e@nixpkgs.nixlore.dev>
In-Reply-To: <579213@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213/commits/f2c872ee1b0e9b2623fe143d2b8980e7a0267d6b
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virtualbox/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/virtualbox/package.nix b/pkgs/by-name/vi/virtualbox/package.nix
index d5f862c60034..6e5f65d0cb46 100644
--- a/pkgs/by-name/vi/virtualbox/package.nix
+++ b/pkgs/by-name/vi/virtualbox/package.nix
@@ -109,7 +109,11 @@ let
     wrapQtAppsHook
     ;
   base = stdenv_32bit.mkDerivation (finalAttrs: {
-    pname = "virtualbox";
+    pname =
+      "virtualbox"
+      + optionalString enableKvm "-kvm"
+      + optionalString headless "-headless"
+      + optionalString enableHardening "-hardened";
     version = "${finalAttrs.virtualboxVersion}${finalAttrs.virtualboxSubVersion}";
 
     inherit

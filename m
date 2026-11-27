From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gale: dynamically link libssh2
Date: Fri, 27 Nov 2026 18:47:28 +0000
Message-ID: <594305.patch.b0193889e083@nixpkgs.nixlore.dev>
In-Reply-To: <594305@nixpkgs.nixlore.dev>
References: <594305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594305/commits/b0193889e083e710be8d5c8d7ea00d81e422c942
X-GitHub-Login: notohh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gale/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index 186691112770..74e53b13a978 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -17,9 +17,11 @@
   aws-lc,
   glib-networking,
   libsoup_3,
+  libssh2,
   openssl,
   sqlite,
   webkitgtk_4_1,
+  zlib,
 
   nix-update-script,
 }:
@@ -93,9 +95,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
     glib-networking # needed to load icons
     libsoup_3
+    libssh2
     openssl
     sqlite
     webkitgtk_4_1
+    zlib
   ];
 
   passthru.updateScript = nix-update-script { };

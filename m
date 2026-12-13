From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] efibooteditor: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:18:04 +0000
Message-ID: <601776.patch.2bc462bb7d98@nixpkgs.nixlore.dev>
In-Reply-To: <601776@nixpkgs.nixlore.dev>
References: <601776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601776/commits/2bc462bb7d989d0396ff3ae0c434a798d5d66234
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efibooteditor/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ef/efibooteditor/package.nix b/pkgs/by-name/ef/efibooteditor/package.nix
index 83988283f46a..773a49444690 100644
--- a/pkgs/by-name/ef/efibooteditor/package.nix
+++ b/pkgs/by-name/ef/efibooteditor/package.nix
@@ -20,7 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-OtNZA2K6Kr4IHnTw0i+evHJmBx9oAGKuU90XtUfXKy0=";
   };
 
-  buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isLinux efivar;
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg # SVG icons
+    zlib
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux efivar;
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     cmake

From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upower: don't pass unnecessary nativeBuildInputs
Date: Thu, 03 Aug 2023 10:06:24 +0000
Message-ID: <246945.patch.dce69412a152@nixpkgs.nixlore.dev>
In-Reply-To: <246945@nixpkgs.nixlore.dev>
References: <246945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246945/commits/dce69412a1522c2ee1bf2e8f990146abd7aa9a2d
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/upower/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
index f149e9153583..25b20a1ce5ff 100644
--- a/pkgs/os-specific/linux/upower/default.nix
+++ b/pkgs/os-specific/linux/upower/default.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     python3
-    gtk-doc
     docbook-xsl-nons
     gettext
     gobject-introspection
@@ -68,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     pkg-config
     rsync
+  ] ++ lib.optionals withDocs [
+    gtk-doc
   ];
 
   buildInputs = [

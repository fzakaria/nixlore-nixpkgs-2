From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpdfview: fix build pin poppler
Date: Wed, 12 Jul 2023 09:26:17 +0000
Message-ID: <243035.patch.ff3b4aadffdf@nixpkgs.nixlore.dev>
In-Reply-To: <243035@nixpkgs.nixlore.dev>
References: <243035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243035/commits/ff3b4aadffdf5d9d1aff9384b26b6c91af348e61
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/qpdfview/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/qpdfview/default.nix b/pkgs/applications/office/qpdfview/default.nix
index 6cc26c95a05b..2b9744a346bb 100644
--- a/pkgs/applications/office/qpdfview/default.nix
+++ b/pkgs/applications/office/qpdfview/default.nix
@@ -30,7 +30,15 @@ mkDerivation rec {
   buildInputs = [
     qtbase
     qtsvg
-    poppler
+    # Until qpdfview builds with latest poppler
+    (poppler.overrideAttrs
+      (old: {
+        version = "23.02.0";
+        src = fetchurl {
+          url = "https://poppler.freedesktop.org/poppler-23.02.0.tar.xz";
+          hash = "sha256-MxXdonD+KzXPH0HSdZSMOWUvqGO5DeB2b2spPZpVj8k=";
+        };
+      }))
     djvulibre
     libspectre
     cups

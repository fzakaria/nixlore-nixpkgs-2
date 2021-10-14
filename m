From: =?utf-8?q?Andr=C3=A9_Vitor_de_Lima_Matos?= <andre.vmatos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] breeze-gtk: fix build script permission
Date: Thu, 14 Oct 2021 20:53:12 +0000
Message-ID: <141670.patch.9e36a223d26b@nixpkgs.nixlore.dev>
In-Reply-To: <141670@nixpkgs.nixlore.dev>
References: <141670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141670/commits/9e36a223d26b407f4000b163907a5a7690625fb1
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/breeze-gtk.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/plasma-5/breeze-gtk.nix b/pkgs/desktops/plasma-5/breeze-gtk.nix
index 1be3fe1c3098..28cda3eb1467 100644
--- a/pkgs/desktops/plasma-5/breeze-gtk.nix
+++ b/pkgs/desktops/plasma-5/breeze-gtk.nix
@@ -10,5 +10,8 @@ mkDerivation {
     sed -i cmake/FindGTKEngine.cmake \
       -e "s|\''${KDE_INSTALL_FULL_LIBDIR}|${getLib gtk2}/lib|"
   '';
+  preBuild = ''
+    chmod +x src/build_theme.sh
+  '';
   cmakeFlags = [ "-DWITH_GTK3_VERSION=3.22" ];
 }

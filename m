From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mate-power-manager: enable strictDeps
Date: Sun, 06 Dec 2026 15:03:44 +0000
Message-ID: <598335.patch.e6c99874f380@nixpkgs.nixlore.dev>
In-Reply-To: <598335@nixpkgs.nixlore.dev>
References: <598335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598335/commits/e6c99874f3803cd0399e46aab8302fd979c771b4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-power-manager/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mate-power-manager/package.nix b/pkgs/by-name/ma/mate-power-manager/package.nix
index a46e9e41daee..534482baff99 100644
--- a/pkgs/by-name/ma/mate-power-manager/package.nix
+++ b/pkgs/by-name/ma/mate-power-manager/package.nix
@@ -34,17 +34,20 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "jr3LdLYH6Ggza6moFGze+Pl7zlNcKwyzv2UMWPce7iE=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     pkg-config
     gettext
+    dbus-glib # dbus-binding-tool
+    itstool
     libtool
+    libxml2 # xmllint
     wrapGAppsHook3
   ];
 
   buildInputs = [
     glib
-    itstool
-    libxml2
     libcanberra-gtk3
     gtk3
     libsecret

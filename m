From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mate-sensors-applet: enable strictDeps
Date: Sun, 06 Dec 2026 15:03:45 +0000
Message-ID: <598335.patch.ba7f440d524f@nixpkgs.nixlore.dev>
In-Reply-To: <598335@nixpkgs.nixlore.dev>
References: <598335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598335/commits/ba7f440d524fbaa314cbb6aa1b46ad8cb816d0a3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-sensors-applet/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mate-sensors-applet/package.nix b/pkgs/by-name/ma/mate-sensors-applet/package.nix
index a8496deb4f96..dfb55585b402 100644
--- a/pkgs/by-name/ma/mate-sensors-applet/package.nix
+++ b/pkgs/by-name/ma/mate-sensors-applet/package.nix
@@ -35,16 +35,18 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     pkg-config
     gettext
     itstool
+    libxml2 # xmllint
+    libxslt # xsltproc
   ];
 
   buildInputs = [
     gtk3
-    libxml2
-    libxslt
     libatasmart
     libnotify
     lm_sensors

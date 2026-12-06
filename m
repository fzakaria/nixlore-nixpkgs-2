From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mate-applets: enable strictDeps
Date: Sun, 06 Dec 2026 15:03:42 +0000
Message-ID: <598335.patch.997325e64f99@nixpkgs.nixlore.dev>
In-Reply-To: <598335@nixpkgs.nixlore.dev>
References: <598335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598335/commits/997325e64f9972f608c8aa2e988c72da0f6f5b24
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-applets/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/mate-applets/package.nix b/pkgs/by-name/ma/mate-applets/package.nix
index e612960e63ed..30bd678d732c 100644
--- a/pkgs/by-name/ma/mate-applets/package.nix
+++ b/pkgs/by-name/ma/mate-applets/package.nix
@@ -38,9 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "pZZxQVJ9xbFy0yKmADwjruwlMWD2ULs2QwoG3a76fi4=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     gettext
     itstool
+    libxml2 # xmllint
     pkg-config
     wrapGAppsHook3
   ];

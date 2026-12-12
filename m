From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] moserial: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:39:31 +0000
Message-ID: <601564.patch.93a729a7b036@nixpkgs.nixlore.dev>
In-Reply-To: <601564@nixpkgs.nixlore.dev>
References: <601564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601564/commits/93a729a7b03687e7064b5bfdf480b86fb078318d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moserial/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moserial/package.nix b/pkgs/by-name/mo/moserial/package.nix
index 779a4a5e3e5f..29fd617c4c60 100644
--- a/pkgs/by-name/mo/moserial/package.nix
+++ b/pkgs/by-name/mo/moserial/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wfdI51ECqVNcUrIVjYBijf/yqpiwSQeMiKaVJSSma3k=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     intltool
@@ -34,12 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     vala
     wrapGAppsHook3
+    yelp-tools
   ];
 
   buildInputs = [
     glib
     graphviz
-    yelp-tools
     gtk3
   ];
 

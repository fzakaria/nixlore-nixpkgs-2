From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] koules: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:24:28 +0000
Message-ID: <602049.patch.27854d5a66f2@nixpkgs.nixlore.dev>
In-Reply-To: <602049@nixpkgs.nixlore.dev>
References: <602049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602049/commits/27854d5a66f2f010e90058ab2ee7bd70b9270c0f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koules/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/koules/package.nix b/pkgs/by-name/ko/koules/package.nix
index 02f7ba6ddb04..c57447599223 100644
--- a/pkgs/by-name/ko/koules/package.nix
+++ b/pkgs/by-name/ko/koules/package.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-w2+T/q/uvVmYO/RBACQOZ6hKi6yr1+5SjJMEbe/kohs=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     imake
     gccmakedep
@@ -42,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Debian maintains lots of patches for koules. Let's include all of them.
   prePatch = ''
-    patches="$patches $(cat ${debian-extras}/patches/series | sed 's|^|${debian-extras}/patches/|')"
+    appendToVar patches $(cat ${debian-extras}/patches/series | sed 's|^|${debian-extras}/patches/|')
   '';
 
   postPatch = ''

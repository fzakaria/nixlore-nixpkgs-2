From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] iio-oscilloscope: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:36:27 +0000
Message-ID: <601561.patch.a0018c06fb29@nixpkgs.nixlore.dev>
In-Reply-To: <601561@nixpkgs.nixlore.dev>
References: <601561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601561/commits/a0018c06fb297c77712d4ede01a8e21f2275c4ac
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-oscilloscope/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
index 4626dd58bdb2..a600638368b7 100644
--- a/pkgs/by-name/ii/iio-oscilloscope/package.nix
+++ b/pkgs/by-name/ii/iio-oscilloscope/package.nix
@@ -16,6 +16,7 @@
   libxml2,
   curl,
   jansson,
+  bashNonInteractive,
   enable9361 ? true,
   libad9361,
   # enable9166 ? true,
@@ -52,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '${"\${CMAKE_SYSTEM_NAME} MATCHES \"Linux\""}' 'TRUE'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -62,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of the osc-wrapper script
     libiio
     glib
     gtk3

From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] web-eid-app: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:00:00 +0000
Message-ID: <602034.patch.e9057a4a3d98@nixpkgs.nixlore.dev>
In-Reply-To: <602034@nixpkgs.nixlore.dev>
References: <602034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602034/commits/e9057a4a3d986b50cef28f29f9554305383ec73b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/web-eid-app/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/we/web-eid-app/package.nix b/pkgs/by-name/we/web-eid-app/package.nix
index 8c174b646f63..74e408ed6752 100644
--- a/pkgs/by-name/we/web-eid-app/package.nix
+++ b/pkgs/by-name/we/web-eid-app/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -31,6 +34,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gtest # required during build of lib/libelectronic-id/lib/libpcsc-cpp
     pcsclite
+    qt6.qtbase
+    qt6.qtsvg
   ];
 
   meta = {

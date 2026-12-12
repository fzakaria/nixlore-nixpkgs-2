From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] web-eid-app: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:33:29 +0000
Message-ID: <601560.patch.3899f6485c9d@nixpkgs.nixlore.dev>
In-Reply-To: <601560@nixpkgs.nixlore.dev>
References: <601560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601560/commits/3899f6485c9d38fdd1b8c3de4960e5f6867699a7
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

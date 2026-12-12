From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] cl-launch: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:30:23 +0000
Message-ID: <601557.patch.5baac9813328@nixpkgs.nixlore.dev>
In-Reply-To: <601557@nixpkgs.nixlore.dev>
References: <601557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601557/commits/5baac98133285372bd63b920eb5302c41ee8d234
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cl-launch/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cl/cl-launch/package.nix b/pkgs/by-name/cl/cl-launch/package.nix
index 122cd5fe9479..61c9023b6888 100644
--- a/pkgs/by-name/cl/cl-launch/package.nix
+++ b/pkgs/by-name/cl/cl-launch/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cl-launch";
@@ -12,6 +13,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-v5aURs2Verhn2HmGiijvY9br20OTPFrOGBWsb6cHhSQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/cl-launch
+  buildInputs = [ bashNonInteractive ];
+
   preConfigure = ''
     mkdir -p "$out/bin"
   '';

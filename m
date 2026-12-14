From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gvfs: hardcode wsdd path
Date: Mon, 14 Dec 2026 01:12:55 +0000
Message-ID: <602146.patch.a70739dc1270@nixpkgs.nixlore.dev>
In-Reply-To: <602146@nixpkgs.nixlore.dev>
References: <602146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602146/commits/a70739dc1270e1d0710a63007b621292a6ce0542
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gvfsd-wsdd spawns wsdd by bare name from PATH. Unless the user happens
to have wsdd installed, browsing the "Network" location fails with
"Failed to spawn the underlying wsdd daemon".
---
 pkgs/by-name/gv/gvfs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gv/gvfs/package.nix b/pkgs/by-name/gv/gvfs/package.nix
index 7f5201122d94..8b0912fd3b0b 100644
--- a/pkgs/by-name/gv/gvfs/package.nix
+++ b/pkgs/by-name/gv/gvfs/package.nix
@@ -24,6 +24,7 @@
   docbook_xsl,
   docbook_xml_dtd_42,
   samba,
+  wsdd,
   libmtp,
   gnomeSupport ? false,
   gnome,
@@ -59,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs test
+    substituteInPlace daemon/meson.build \
+      --replace-fail '-DWSDD_PROGRAM="wsdd"' '-DWSDD_PROGRAM="${lib.getExe wsdd}"'
   '';
 
   nativeBuildInputs = [

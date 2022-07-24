From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] power-profiles-daemon: Fix GI_TYPELIB_PATH for tests
Date: Sun, 24 Jul 2022 11:29:54 +0000
Message-ID: <182687.patch.ae5ee4259707@nixpkgs.nixlore.dev>
In-Reply-To: <182687@nixpkgs.nixlore.dev>
References: <182687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182687/commits/ae5ee425970705e3fe06886f294eeed897f791f3
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobject-introspection doesn't handle checkInputs since
https://github.com/NixOS/nixpkgs/pull/177538.
Added umockdev to buildInputs.
---
 pkgs/os-specific/linux/power-profiles-daemon/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
index b51a5fed0c24..402b2536163c 100644
--- a/pkgs/os-specific/linux/power-profiles-daemon/default.nix
+++ b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation rec {
     glib
     polkit
     python3 # for cli tool
+    # Duplicate from checkInputs until https://github.com/NixOS/nixpkgs/issues/161570 is solved
+    umockdev
   ];
 
   strictDeps = true;

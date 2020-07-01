From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tint2: fix doc directory
Date: Wed, 01 Jul 2020 14:51:18 +0000
Message-ID: <91949.patch.5c021a4bbd81@nixpkgs.nixlore.dev>
In-Reply-To: <91949@nixpkgs.nixlore.dev>
References: <91949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91949/commits/5c021a4bbd813a98de960e2e804425f69f559a74
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation files should not be installed directly at $out/share/doc
because they may collide with files from other packages when paths are
linked in the system environment.
---
 pkgs/applications/misc/tint2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/tint2/default.nix b/pkgs/applications/misc/tint2/default.nix
index 242a4e76c05a..326dd3c0d92a 100644
--- a/pkgs/applications/misc/tint2/default.nix
+++ b/pkgs/applications/misc/tint2/default.nix
@@ -59,6 +59,10 @@ stdenv.mkDerivation rec {
     libstartup_notification
   ];
 
+  cmakeFlags = [
+    "-Ddocdir=share/doc/${pname}"
+  ];
+
   postPatch = ''
     for f in ./src/launcher/apps-common.c \
              ./src/launcher/icon-theme-common.c

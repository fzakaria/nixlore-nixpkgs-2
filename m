From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libselinux: use substituteInPlace
Date: Wed, 14 Apr 2021 22:08:30 +0000
Message-ID: <119472.patch.4e33ca0d8d3e@nixpkgs.nixlore.dev>
In-Reply-To: <119472@nixpkgs.nixlore.dev>
References: <119472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119472/commits/4e33ca0d8d3e4a277538386a3531dc9fb241996f
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libselinux/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
index 3b1715a51d1f..1c6284fb5f1a 100644
--- a/pkgs/os-specific/linux/libselinux/default.nix
+++ b/pkgs/os-specific/linux/libselinux/default.nix
@@ -44,7 +44,8 @@ stdenv.mkDerivation rec {
   ];
 
   prePatch = lib.optional stdenv.hostPlatform.isMusl ''
-    sed -i 's,#include <unistd.h>,,g' src/procattr.c
+    substituteInPlace src/procattr.c \
+      --replace "#include <unistd.h>" ""
   '';
 
   preInstall = ''

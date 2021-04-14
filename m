From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libselinux: fix build with musl
Date: Wed, 14 Apr 2021 22:08:29 +0000
Message-ID: <119472.patch.30c536266836@nixpkgs.nixlore.dev>
In-Reply-To: <119472@nixpkgs.nixlore.dev>
References: <119472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119472/commits/30c536266836841bba6fb337e6b68f1332beeb22
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libselinux/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
index 6582c6d8e8d6..3b1715a51d1f 100644
--- a/pkgs/os-specific/linux/libselinux/default.nix
+++ b/pkgs/os-specific/linux/libselinux/default.nix
@@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
     "LIBSEPOLA=${lib.getLib libsepol}/lib/libsepol.a"
   ];
 
+  prePatch = lib.optional stdenv.hostPlatform.isMusl ''
+    sed -i 's,#include <unistd.h>,,g' src/procattr.c
+  '';
+
   preInstall = ''
     mkdir -p $py/${python3.sitePackages}/selinux
   '';

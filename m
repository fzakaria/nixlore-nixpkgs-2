From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gvfs: disable wsdd backend when udevSupport is false
Date: Mon, 14 Dec 2026 01:12:54 +0000
Message-ID: <602146.patch.d7fd06fc2c9a@nixpkgs.nixlore.dev>
In-Reply-To: <602146@nixpkgs.nixlore.dev>
References: <602146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602146/commits/d7fd06fc2c9ad47d089357c29255611969ccf58c
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wsdd backend lists discovered hosts as smb:// URIs, so it is useless
when the smb backend is disabled.
---
 pkgs/by-name/gv/gvfs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gv/gvfs/package.nix b/pkgs/by-name/gv/gvfs/package.nix
index 0597d71c68ce..7f5201122d94 100644
--- a/pkgs/by-name/gv/gvfs/package.nix
+++ b/pkgs/by-name/gv/gvfs/package.nix
@@ -115,6 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dfuse=false"
     "-Dcdda=false"
     "-Dsmb=false"
+    "-Dwsdd=false" # wsdd backend links discovered hosts as smb:// URIs
     "-Dmtp=false"
     "-Dadmin=false"
     "-Dgphoto2=false"

From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cjdns: don't set -Wno-error=stringop-overread with gcc<11
Date: Sun, 17 Apr 2022 00:58:12 +0000
Message-ID: <168997.patch.c705239a5de1@nixpkgs.nixlore.dev>
In-Reply-To: <168997@nixpkgs.nixlore.dev>
References: <168997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168997/commits/c705239a5de14642f50f7755dd91b38e0ffcf3cd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build would error out on aarch64-linux with

> cc1: error: '-Werror=stringop-overread': no option -Wstringop-overread
---
 pkgs/tools/networking/cjdns/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/cjdns/default.nix b/pkgs/tools/networking/cjdns/default.nix
index 5fa39f6281b9..e8dc5e370bea 100644
--- a/pkgs/tools/networking/cjdns/default.nix
+++ b/pkgs/tools/networking/cjdns/default.nix
@@ -19,8 +19,9 @@ stdenv.mkDerivation rec {
     "-O2"
     "-Wno-error=array-bounds"
     "-Wno-error=stringop-overflow"
-    "-Wno-error=stringop-overread"
     "-Wno-error=stringop-truncation"
+  ] ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") [
+    "-Wno-error=stringop-overread"
   ];
 
   buildPhase =

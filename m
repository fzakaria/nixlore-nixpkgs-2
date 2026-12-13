From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] miniupnpd: use finalAttrs
Date: Sun, 13 Dec 2026 17:50:11 +0000
Message-ID: <601946.patch.c0c66915fc02@nixpkgs.nixlore.dev>
In-Reply-To: <601946@nixpkgs.nixlore.dev>
References: <601946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601946/commits/c0c66915fc02861d312f5623b2ea205d4c1555b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 6d783ca2ad774adc9d035a03db7271da4a3cc389)
---
 pkgs/by-name/mi/miniupnpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
index b63ff9b0ad1c..73ba53b70839 100644
--- a/pkgs/by-name/mi/miniupnpd/package.nix
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -46,12 +46,12 @@ let
       }
       .${firewall};
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "miniupnpd";
   version = "2.3.12";
 
   src = fetchurl {
-    url = "https://miniupnp.tuxfamily.org/files/miniupnpd-${version}.tar.gz";
+    url = "https://miniupnp.tuxfamily.org/files/miniupnpd-${finalAttrs.version}.tar.gz";
     hash = "sha256-f+/mToohNSMLjshaba6JhS3p+XJlAUwoS7Qe2tq02JU=";
   };
 
@@ -125,4 +125,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd3;
     mainProgram = "miniupnpd";
   };
-}
+})

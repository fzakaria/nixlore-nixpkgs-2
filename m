From: "Rohan Hart" <rohan.hart@fronde.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oracle-xe: make scripts executable
Date: Thu, 25 Jun 2020 22:30:43 +0000
Message-ID: <91524.patch.652fbbf11bff@nixpkgs.nixlore.dev>
In-Reply-To: <91524@nixpkgs.nixlore.dev>
References: <91524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91524/commits/652fbbf11bfffdbd404a9e0648e8dd251fe413fa
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Oracle RPM contains some scripts which are not marked executable.
Fixes #47383
---
 pkgs/servers/sql/oracle-xe/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/oracle-xe/default.nix b/pkgs/servers/sql/oracle-xe/default.nix
index b14b3d9f6ad4..f734810168a6 100644
--- a/pkgs/servers/sql/oracle-xe/default.nix
+++ b/pkgs/servers/sql/oracle-xe/default.nix
@@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
 
   unpackCmd = ''
     (mkdir -p "${pname}-${version}" && cd "${pname}-${version}" &&
-      ${rpmextract}/bin/rpmextract "$curSrc")
+      ${rpmextract}/bin/rpmextract "$curSrc" &&
+      chmod +x u01/app/oracle/product/11.2.0/xe/bin/*)
   '';
 
   buildPhase = let

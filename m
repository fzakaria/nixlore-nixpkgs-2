From: "Ivan Tham" <pickfire@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gtk2: refactor use passthru for build
Date: Sun, 18 Oct 2020 09:41:50 +0000
Message-ID: <100947.patch.ec3a70dbf344@nixpkgs.nixlore.dev>
In-Reply-To: <100947@nixpkgs.nixlore.dev>
References: <100947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100947/commits/ec3a70dbf3447674edb9fadd133b2fbc2d333146
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use passthru to prevent rebuild.
---
 pkgs/development/libraries/gtk/2.x.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index be5f8521f9c8..4d3a29468542 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -12,9 +12,15 @@ assert cupsSupport -> cups != null;
 
 with stdenv.lib;
 
-stdenv.mkDerivation rec {
+let
   pname = "gtk+";
-  version = "2.24.32";
+  version = "2.24.32"; # remove passthru on next update
+in
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  
+  # passthru to prevent rebuild but allow pname and version
+  passthru = { inherit pname version; };
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtk+/2.24/${pname}-${version}.tar.xz";

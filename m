From: "Ivan Tham" <pickfire@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gtk+: refactor name
Date: Sun, 18 Oct 2020 09:41:49 +0000
Message-ID: <100947.patch.1d65c5366544@nixpkgs.nixlore.dev>
In-Reply-To: <100947@nixpkgs.nixlore.dev>
References: <100947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100947/commits/1d65c5366544db3581c1d4799a308eb03c9d8430
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use newer pname + version instead of name, I will be using this
when packaging lxde.
---
 pkgs/development/libraries/gtk/2.x.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 09cb016dbb6a..be5f8521f9c8 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -13,10 +13,11 @@ assert cupsSupport -> cups != null;
 with stdenv.lib;
 
 stdenv.mkDerivation rec {
-  name = "gtk+-2.24.32";
+  pname = "gtk+";
+  version = "2.24.32";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gtk+/2.24/${name}.tar.xz";
+    url = "mirror://gnome/sources/gtk+/2.24/${pname}-${version}.tar.xz";
     sha256 = "b6c8a93ddda5eabe3bfee1eb39636c9a03d2a56c7b62828b359bf197943c582e";
   };
 

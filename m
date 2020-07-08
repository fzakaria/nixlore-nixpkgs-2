From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webkitgtk: 2.28.2 -> 2.29.3
Date: Wed, 08 Jul 2020 13:49:45 +0000
Message-ID: <92716.patch.3d882203a195@nixpkgs.nixlore.dev>
In-Reply-To: <92716@nixpkgs.nixlore.dev>
References: <92716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92716/commits/3d882203a195b451a0fc995b972df2ed939550d8
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 53d0ae966b2d..3a223229e862 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -51,6 +51,7 @@
 , xdg-dbus-proxy
 , substituteAll
 , glib
+, systemd
 }:
 
 assert enableGeoLocation -> geoclue2 != null;
@@ -61,13 +62,13 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   pname = "webkitgtk";
-  version = "2.28.2";
+  version = "2.29.3";
 
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
     url = "https://webkitgtk.org/releases/${pname}-${version}.tar.xz";
-    sha256 = "1g9hik3bprki5s9d7y5288q5irwckbzajr6rnlvjrlnqrwjkblmr";
+    sha256 = "164k7fj1rlsnvljv0nrx3sb6mzmmz1257yaaax7ggvky24haq8da";
   };
 
   patches = optionals stdenv.isLinux [
@@ -147,6 +148,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     gtk3
     libsoup
+    systemd
   ];
 
   cmakeFlags = [

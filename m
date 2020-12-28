From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libu2f-host: expose udev rules outside of derivation
Date: Mon, 28 Dec 2020 19:47:10 +0000
Message-ID: <107830.patch.efecda94a9c2@nixpkgs.nixlore.dev>
In-Reply-To: <107830@nixpkgs.nixlore.dev>
References: <107830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107830/commits/efecda94a9c24210a5466c713a334118fcff106b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libu2f-host/default.nix         | 10 ++++++++-
 .../libraries/libu2f-host/udev-rules.nix      | 21 +++++++++++++++++++
 2 files changed, 30 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/libu2f-host/udev-rules.nix

diff --git a/pkgs/development/libraries/libu2f-host/default.nix b/pkgs/development/libraries/libu2f-host/default.nix
index a9c62673115a..a0c5c166f53f 100644
--- a/pkgs/development/libraries/libu2f-host/default.nix
+++ b/pkgs/development/libraries/libu2f-host/default.nix
@@ -1,5 +1,9 @@
-{ stdenv, fetchurl, fetchpatch, pkgconfig, json_c, hidapi }:
+{ stdenv, callPackage, fetchurl, fetchpatch, pkgconfig, json_c, hidapi }:
 
+let
+  # expose udev rules without needing to have a full build of libu2f-host
+  udev-rules = callPackage ./udev-rules.nix { };
+in
 stdenv.mkDerivation rec {
   pname = "libu2f-host";
   version = "1.1.10";
@@ -23,6 +27,10 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  passthru = {
+    inherit udev-rules;
+  };
+
   meta = with stdenv.lib; {
     homepage = "https://developers.yubico.com/libu2f-host";
     description = "A C library and command-line tool that implements the host-side of the U2F protocol";
diff --git a/pkgs/development/libraries/libu2f-host/udev-rules.nix b/pkgs/development/libraries/libu2f-host/udev-rules.nix
new file mode 100644
index 000000000000..08316d9952a3
--- /dev/null
+++ b/pkgs/development/libraries/libu2f-host/udev-rules.nix
@@ -0,0 +1,21 @@
+{ stdenvNoCC
+, libu2f-host
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "libu2f-host-udev-rules";
+
+  inherit (libu2f-host) version src;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/etc/udev/rules.d/
+    cp *.rules $out/etc/udev/rules.d/
+  '';
+
+  meta = libu2f-host.meta // {
+    Description = "Yubikey udev rules";
+  };
+}

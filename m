From: "Jakob Hagl" <jakob.hagl@hellothere.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] nzyme: restructure default.nix
Date: Wed, 13 Oct 2021 10:01:44 +0000
Message-ID: <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
In-Reply-To: <141480@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480/commits/7afe5467b68c1720cffad103d9c5efde00533b5c
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/nzyme/default.nix | 47 +++++++++++++++----------
 1 file changed, 28 insertions(+), 19 deletions(-)

diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
index eed20f8c4311..de3eb996da77 100644
--- a/pkgs/servers/web-apps/nzyme/default.nix
+++ b/pkgs/servers/web-apps/nzyme/default.nix
@@ -1,26 +1,35 @@
-# a simple derivation for nyzme, a wIDS for the raspberry pi
-
-
 { stdenv, lib, fetchurl, jre }:
 stdenv.mkDerivation rec {
-    pname = "nzyme";
-    version = "1.1.1";
+  pname = "nzyme";
+  version = "1.1.1";
+
+  src = fetchurl {
+    url = "https://assets.nzyme.org/releases/${pname}-${version}.jar";
+    sha256 = "1ygbblgqqwad389g2szabdacc218b4bvm240fk4l73x7w8halr9b";
+  };
+
+  buildPhase = ''
+    jar=$src
 
-    builder = ./builder.sh;
+    mkdir -p $out/share/java
+    cp $jar $out/share/java/nzyme.jar
 
-    src = fetchurl {
-        url = "https://assets.nzyme.org/releases/${pname}-${version}.jar";
-        sha256 = "1ygbblgqqwad389g2szabdacc218b4bvm240fk4l73x7w8halr9b";
-    };
+    mkdir -p $out/bin
+    cat > $out/bin/nzyme <<EOF
+    #! $SHELL -e
+    exec $jre/bin/java -jar $out/share/java/nzyme.jar --config-file \$1
+    EOF
+    chmod +x $out/bin/nzyme
+  '';
 
-    buildInputs = [ ];
-    dontUnpack = true;
-    inherit jre;
+  inherit jre;
+  dontInstall = true;
+  dontUnpack = true;
 
-    meta = {
-        homepage = "https://www.nzyme.org/";
-        description = "A program to detect attacks against wireless networks";
-        license = lib.licenses.sspl;
-        maintainers = with lib.maintainers; [ jakobu5 ];
-    };
+  meta = with lib; {
+    homepage = "https://www.nzyme.org/";
+    description = "A program to detect attacks against wireless networks";
+    license = licenses.sspl;
+    maintainers = with maintainers; [ jakobu5 ];
+  };
 }

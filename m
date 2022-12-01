From: "Joeri Exelmans" <joeri.exelmans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tapaal: init at 3.9.3
Date: Thu, 01 Dec 2022 14:08:31 +0000
Message-ID: <203931.patch.1cb70ab9916e@nixpkgs.nixlore.dev>
In-Reply-To: <203931@nixpkgs.nixlore.dev>
References: <203931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203931/commits/1cb70ab9916e4b31b69089a2e05056c858a03701
X-GitHub-Login: joeriexelmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/programming/tapaal/default.nix    | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/science/programming/tapaal/default.nix

diff --git a/pkgs/applications/science/programming/tapaal/default.nix b/pkgs/applications/science/programming/tapaal/default.nix
new file mode 100644
index 000000000000..a394fb8a744e
--- /dev/null
+++ b/pkgs/applications/science/programming/tapaal/default.nix
@@ -0,0 +1,59 @@
+{ lib, stdenv, fetchurl, unzip, makeDesktopItem, openjdk17 }:
+
+let
+  desktopItem = makeDesktopItem {
+    name = "tapaal";
+    exec = "tapaal";
+    icon = "tapaal";
+    desktopName = "TAPAAL";
+    comment = "Tool for editing, simulation and verification of P/T and timed-arc Petri Nets.";
+    categories = [ "Science" "ComputerScience" ];
+  };
+
+  icon = fetchurl {
+    url = "https://www.tapaal.net/images/tapaal.png";
+    sha256 = "c25b1a2dd773692e4cf4c13c2e78ac30245cb2389bda7bc886361f7a263a7a57";
+  };
+
+in stdenv.mkDerivation rec {
+  pname = "tapaal";
+  version = "3.9.3";
+
+  src = fetchurl {
+    url = "https://download.tapaal.net/tapaal/tapaal-3.9/${pname}-${version}-linux64.zip";
+    sha256 = "234a8cd500420235a330349d38099643a774ed375ee96cb0552d3236c2a92b6f";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/opt
+    mkdir -p $out/share/doc
+    mkdir -p $out/share/applications
+    mkdir -p $out/share/icons/hicolor/60x60/apps/
+
+    cp -r bin lib $out/opt
+    cp LICENSE.txt README.txt $out/share/doc
+
+    # Create wrapper script:
+    echo "#!/bin/sh" > $out/bin/tapaal
+    echo "${openjdk17}/bin/java -cp '$out/opt/lib/*' 'TAPAAL' 'tapaal'" >> $out/bin/tapaal
+    chmod +x $out/bin/tapaal
+
+    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+
+    cp ${icon} $out/share/icons/hicolor/60x60/apps/tapaal.png
+  '';
+
+  meta = with lib; {
+    description = "A tool for editing, simulation and verification of P/T and timed-arc Petri Nets";
+    homepage = "https://www.tapaal.net/";
+    license = licenses.osl3;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    platforms = platforms.all;
+    maintainers = with maintainers; [ joeriexelmans ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93bdfe17a1b5..f05bbde28b56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35759,6 +35759,8 @@ with pkgs;
 
   groove = callPackage ../applications/science/programming/groove { };
 
+  tapaal = callPackage ../applications/science/programming/tapaal { };
+
   plm = callPackage ../applications/science/programming/plm { };
 
   ### SCIENCE/LOGIC

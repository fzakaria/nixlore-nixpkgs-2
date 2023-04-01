From: "Aroun Olorin" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] anylogic-ple: init at 8.8.2
Date: Sat, 01 Apr 2023 05:00:35 +0000
Message-ID: <224169.patch.bdd29a9e9cb6@nixpkgs.nixlore.dev>
In-Reply-To: <224169@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169/commits/bdd29a9e9cb6de2ae1ceb2f722f251d4a95844ef
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/anylogic/default.nix        | 67 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/applications/science/logic/anylogic/default.nix

diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
new file mode 100644
index 000000000000..55261eb4557c
--- /dev/null
+++ b/pkgs/applications/science/logic/anylogic/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gnutar,
+  steam-run,
+  makeDesktopItem,
+  copyDesktopItems,
+}: let
+  desktopItem = makeDesktopItem {
+    desktopName = "AnyLogic Personal Learning Edition";
+    genericName = "AnyLogic Personal Learning Edition - for beginners and students";
+    categories = ["Science"];
+    exec = "anylogic";
+    name = "anylogic-ple";
+    icon = "anylogic-ple";
+  };
+in
+  stdenv.mkDerivation rec {
+    pname = "anylogic-ple";
+    version = "8.8.2";
+
+    src = fetchurl {
+      url = "https://files.anylogic.com/${pname}-${version}.linux.x86_64.tgz.bin";
+      sha256 = "0n372fq6q1pr0y3qxwdf5xxx9phmlyrjjgji861qilrqdg4cmzcp";
+    };
+
+    nativeBuildInputs = [copyDesktopItems gnutar];
+    buildInputs = [steam-run];
+
+    unpackPhase = ":";
+    installPhase = ''
+      runHook preInstall
+      tail -n +374 $src > anylogic_extracted.tgz
+      tar zxf anylogic_extracted.tgz
+      rm anylogic_extracted.tgz
+      cd ./anylogic
+      pwd
+      printf "directory and ready to run.\n\n"
+      chmod -R a+wr plugins/com.anylogic.examples_*
+      cd ..
+      mkdir -p $out/opt
+      mv anylogic $out/opt
+      mkdir -p $out/share/icons
+      ln -s $out/opt/anylogic/icon.xpm $out/share/icons/anylogic-ple.xpm
+
+      mkdir -p $out/bin
+      cat > $out/bin/anylogic <<EOF
+      #! $SHELL -e
+      exec ${steam-run}/bin/steam-run $out/opt/anylogic/anylogic
+      EOF
+      chmod +x $out/bin/anylogic
+
+      runHook postInstall
+    '';
+
+    desktopItems = [desktopItem];
+
+    meta = with lib; {
+      homepage = "https://www.anylogic.com/";
+      description = "AnyLogic is a cross-platform multimethod simulation modeling tool developed by The AnyLogic Company (former XJ Technologies). It supports agent-based, discrete event, and system dynamics simulation methodologies";
+      sourceProvenance = with sourceTypes; [binaryBytecode];
+      license = licenses.unfreeRedistributable;
+      platforms = ["x86_64-linux" "x86_64-darwin"];
+      maintainers = with maintainers; [zahrun];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5543f7f5560b..c189127aa756 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38769,6 +38769,8 @@ with pkgs;
 
   acgtk = callPackage ../applications/science/logic/acgtk { };
 
+  anylogic-ple = callPackage ../applications/science/logic/anylogic { };
+
   alt-ergo = callPackage ../applications/science/logic/alt-ergo { };
 
   aspino = callPackage ../applications/science/logic/aspino { };

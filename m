From: "luisdomingoaranda" <luisdomingoaranda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kingstvis: init at 3.6.1
Date: Thu, 13 Jul 2023 16:21:14 +0000
Message-ID: <243302.patch.3cedc3323ca2@nixpkgs.nixlore.dev>
In-Reply-To: <243302@nixpkgs.nixlore.dev>
References: <243302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243302/commits/3cedc3323ca2e1ac7fdeb79e976cb7cdb7370703
X-GitHub-Login: propet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  9 +++
 .../science/electronics/kingstvis/default.nix | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 83 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/kingstvis/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2b1df9ae0b31..fb89bb46ef6a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9729,6 +9729,15 @@
     githubId = 22085373;
     name = "Luis Hebendanz";
   };
+  luisdaranda = {
+    email = "luisdomingoaranda@gmail.com";
+    github = "propet";
+    githubId = 8515861;
+    name = "Luis D. Aranda Sánchez";
+    keys = [{
+      fingerprint = "AB7C 81F4 9E07 CC64 F3E7  BC25 DCAC C6F4 AAFC C04E";
+    }];
+  };
   luisnquin = {
     email = "lpaandres2020@gmail.com";
     matrix = "@luisnquin:matrix.org";
diff --git a/pkgs/applications/science/electronics/kingstvis/default.nix b/pkgs/applications/science/electronics/kingstvis/default.nix
new file mode 100644
index 000000000000..c1c01562736a
--- /dev/null
+++ b/pkgs/applications/science/electronics/kingstvis/default.nix
@@ -0,0 +1,72 @@
+{ stdenv
+, buildFHSUserEnv
+, lib
+, fetchurl
+, glib
+, xorg
+, libGL
+, zlib
+, fontconfig
+, freetype
+, xkeyboard_config
+, dbus
+}:
+
+let
+
+  pkg = stdenv.mkDerivation (rec {
+    pname = "kingstvis";
+    version = "3.6.1";
+
+    src = fetchurl {
+      url = "http://res.kingst.site/kfs/KingstVIS_v3.6.1.tar.gz";
+      sha256 = "sha256-WWLlUm7031E8v5EVobXpNo9sURh+S4aVfmhDlWjK7qA=";
+    };
+
+    dontBuild = true;
+    installPhase = ''
+      cp -R . $out
+    '';
+  });
+
+in
+
+buildFHSUserEnv {
+  name = "kingstvis";
+
+  targetPkgs = pkgs: (with pkgs; [
+    glib
+    xorg.libXext
+    xorg.libX11
+    libGL
+    zlib
+    xorg.libXi
+    fontconfig
+    freetype
+    xorg.libXrender
+    xorg.libSM
+    xorg.libICE
+    xorg.libxcb
+    xkeyboard_config
+    dbus
+  ]);
+
+  runScript = "${pkg.outPath}/KingstVIS";
+
+  # usage:
+  # services.udev.packages = [ pkgs.kingstvis ];
+  extraInstallCommands = ''
+    # Install udev rule
+    install -Dvm644 ${pkg.outPath}/Driver/99-Kingst.rules  \
+      $out/lib/udev/rules.d/99-Kingst.rules
+  '';
+
+  meta = {
+    description = "Kingst Virtual Instruments Studio. Software for logic analyzers.";
+    homepage = "http://www.qdkingst.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.luisdaranda ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f23ca4524ab5..835531131eb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16073,6 +16073,8 @@ with pkgs;
 
   knightos-genkfs = callPackage ../development/tools/knightos/genkfs { };
 
+  kingstvis = callPackage ../applications/science/electronics/kingstvis { };
+
   regenkfs = callPackage ../development/tools/knightos/regenkfs { };
 
   knightos-kcc = callPackage ../development/tools/knightos/kcc { };

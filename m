From: "Lyle Mantooth" <lyle.mantooth@primasupply.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alttpr-opentracker: init at 1.6.1
Date: Sat, 12 Dec 2020 20:30:33 +0000
Message-ID: <106789.patch.ec6b4e6af3cc@nixpkgs.nixlore.dev>
In-Reply-To: <106789@nixpkgs.nixlore.dev>
References: <106789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106789/commits/ec6b4e6af3cc066514016b7590972e3dc3017913
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/alttpr-opentracker/default.nix       | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/applications/misc/alttpr-opentracker/default.nix

diff --git a/pkgs/applications/misc/alttpr-opentracker/default.nix b/pkgs/applications/misc/alttpr-opentracker/default.nix
new file mode 100644
index 000000000000..dd71d7ec2fda
--- /dev/null
+++ b/pkgs/applications/misc/alttpr-opentracker/default.nix
@@ -0,0 +1,60 @@
+{ stdenv, fetchurl, autoPatchelfHook, makeWrapper, wrapGAppsHook,
+  curl, dotnet-netcore, dpkg, fontconfig, gcc, gsettings-desktop-schemas, gtk3, lttng-ust, openssl, xorg }:
+
+stdenv.mkDerivation rec {
+  pname = "alttpr-opentracker";
+  version = "1.6.1";
+  src = fetchurl {
+    url = "https://github.com/trippsc2/OpenTracker/releases/download/${version}/OpenTracker.${version}.debian-x64.deb";
+    sha256 = "159c9k5nd4iq7c8f7bqmj3373w24bchayfyq9blsmx68349ls8x8";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    curl
+    dotnet-netcore
+    dpkg
+    fontconfig
+    gcc
+    gsettings-desktop-schemas
+    gtk3
+    lttng-ust
+    makeWrapper
+    openssl
+    wrapGAppsHook
+  ];
+
+  ld_path = stdenv.lib.makeLibraryPath [
+    gtk3
+    openssl
+    xorg.libX11
+    xorg.libXi
+    xorg.xinput
+  ];
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    dpkg --fsys-tarfile $src | tar --extract
+
+    mkdir -p $out/bin
+    mv usr/* $out
+    rm -r $out/local
+
+    chmod -R g-w $out
+
+    makeWrapper $out/share/OpenTracker/OpenTracker $out/bin/OpenTracker \
+      --set DOTNET_SYSTEM_GLOBALIZATION_INVARIANT 1 \
+      --prefix LD_LIBRARY_PATH : ${ld_path}
+  '';
+
+  meta = with stdenv.lib; {
+    description = "An open-source cross-platform tracking app for A Link to the Past Randomizer";
+    homepage = "https://github.com/trippsc2/OpenTracker";
+    downloadPage = "https://github.com/trippsc2/OpenTracker/releases";
+    maintainers = with maintainers; [ islandusurper ];
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6984ee0a757b..1fe5686e615e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20084,6 +20084,8 @@ in
     tcl = tcl-8_5;
   };
 
+  alttpr-opentracker = callPackage ../applications/misc/alttpr-opentracker { };
+
   msgviewer = callPackage ../applications/networking/mailreaders/msgviewer { };
 
   amarok = libsForQt5.callPackage ../applications/audio/amarok { };

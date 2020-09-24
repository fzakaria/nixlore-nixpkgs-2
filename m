From: "Paul Myjavec" <pauly@myjavec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynalist: init at 1.0.5
Date: Thu, 24 Sep 2020 03:29:32 +0000
Message-ID: <98612.patch.30db472bd431@nixpkgs.nixlore.dev>
In-Reply-To: <98612@nixpkgs.nixlore.dev>
References: <98612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98612/commits/30db472bd431e8cd0373ca6f7b49c407713a5449
X-GitHub-Login: pmyjavec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dynalist/default.nix | 57 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/misc/dynalist/default.nix

diff --git a/pkgs/applications/misc/dynalist/default.nix b/pkgs/applications/misc/dynalist/default.nix
new file mode 100644
index 000000000000..3f2e899c56c8
--- /dev/null
+++ b/pkgs/applications/misc/dynalist/default.nix
@@ -0,0 +1,57 @@
+{ stdenv
+, fetchurl
+, makeWrapper
+, electron_4
+, openssl
+}:
+
+let
+  electron = electron_4;
+
+in
+
+stdenv.mkDerivation rec {
+  pname = "dynalist";
+  version = "1.0.5";
+
+  src = fetchurl {
+      url = "https://dynalist.io/standalone/download?file=dynalist.tar.gz";
+      sha256 = "0gn0700w7wzqbsq395rsc21qh2lw7zd83w3anh3h7y6w75987kk2";
+    };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = false;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = let
+    runtimeLibs = [
+      openssl.out
+      stdenv.cc.cc
+    ];
+  in ''
+    mkdir -p $out/bin $out/share/${pname}
+
+    # Applications files.
+    cp -a resources $out/share/${pname}
+    cp -a locales $out/share/${pname}
+
+    # Wrap the application with Electron.
+    makeWrapper "${electron}/bin/electron" "$out/bin/${pname}" \
+      --add-flags "$out/share/${pname}/resources/app.asar" \
+      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath runtimeLibs}"
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with stdenv.lib; {
+    description  = "Outlining and organization application";
+    homepage     = "https://dynalist.io";
+    downloadPage = "https://dynalist.io/download";
+    maintainers  = with maintainers; [ pmyjavec ];
+    license      = licenses.unfree;
+    platforms    = [ "x86_64-linux" ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 277166e9ee6c..a2deff6b9d92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1873,6 +1873,8 @@ in
     enableSSH = true;
   };
 
+  dynalist = callPackage ../applications/misc/dynalist { };
+
   dylibbundler = callPackage ../tools/misc/dylibbundler { };
 
   dynamic-colors = callPackage ../tools/misc/dynamic-colors { };

From: "Carsten Rohrbach" <carsten.rohrbach@codecentric.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merge-request-notifier: init at 1.7.0
Date: Sat, 30 May 2020 06:51:04 +0000
Message-ID: <89203.patch.6dec37295da0@nixpkgs.nixlore.dev>
In-Reply-To: <89203@nixpkgs.nixlore.dev>
References: <89203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89203/commits/6dec37295da0cecc97511b722beadfd980e4220b
X-GitHub-Login: robaca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../merge-request-notifier/default.nix        | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/version-management/merge-request-notifier/default.nix

diff --git a/pkgs/applications/version-management/merge-request-notifier/default.nix b/pkgs/applications/version-management/merge-request-notifier/default.nix
new file mode 100644
index 000000000000..d1e439c920c8
--- /dev/null
+++ b/pkgs/applications/version-management/merge-request-notifier/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchurl, atomEnv, at-spi2-core, xlibs, gnutar, lib }:
+let
+  dynamic-linker = stdenv.cc.bintools.dynamicLinker;
+in stdenv.mkDerivation rec {
+  version = "1.7.0";
+  name = "merge-request-notifier";
+  src = fetchurl {
+    url = "https://github.com/codecentric/merge-request-notifier/releases/download/v1.7.0/merge-request-notifier-${version}.tar.xz";
+    sha256 = "1gyx67rad2p08yr2ky5js8g6xj4jq97g0j8vmsgqa9jqwvq2f65x";
+  };
+
+  phases = "unpackPhase fixupPhase";
+
+  targetPath = "$out/opt/merge-request-notifier";
+
+  unpackPhase = ''
+    mkdir -p ${targetPath}
+    ${gnutar}/bin/tar xf "$src" --strip 1 -C ${targetPath}
+  '';
+
+  rpath = lib.concatStringsSep ":" [
+    atomEnv.libPath
+    "${at-spi2-core.out}/lib"
+    "${xlibs.libX11.out}/lib"
+    "${xlibs.libxcb.out}/lib"
+    targetPath
+  ];
+
+  fixupPhase = ''
+    patchelf --set-interpreter "${dynamic-linker}" --set-rpath "${rpath}" ${targetPath}/merge-request-notifier
+    patchelf --set-interpreter "${dynamic-linker}" --set-rpath "${rpath}" ${targetPath}/chrome-sandbox
+    patchelf --set-rpath "${rpath}" ${targetPath}/libGLESv2.so
+
+    mkdir -p $out/bin
+    ln -s ${targetPath}/merge-request-notifier $out/bin/merge-request-notifier
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Merge Request Notifier";
+    longDescription = "This app shows your GitLab merge requests grouped by projects and WIP status. It is accessible from the system tray.";
+    homepage = "https://github.com/codecentric/merge-request-notifier";
+    license = [ licenses.mit ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ robaca ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba0bf29fa7b5..aaa0587d594d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4733,6 +4733,8 @@ in
 
   memtester = callPackage ../tools/system/memtester { };
 
+  merge-request-notifier = callPackage ../applications/version-management/merge-request-notifier { };
+
   mesa-demos = callPackage ../tools/graphics/mesa-demos { };
 
   mhonarc = perlPackages.MHonArc;

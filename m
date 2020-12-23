From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remarkable-linux-client: init at unstable-2017-10-27
Date: Wed, 23 Dec 2020 08:46:30 +0000
Message-ID: <107450.patch.6c004c06876a@nixpkgs.nixlore.dev>
In-Reply-To: <107450@nixpkgs.nixlore.dev>
References: <107450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107450/commits/6c004c06876a747654aa57e60b1cc1383859980b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remarkable-linux-client/default.nix       | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/office/remarkable-linux-client/default.nix

diff --git a/pkgs/applications/office/remarkable-linux-client/default.nix b/pkgs/applications/office/remarkable-linux-client/default.nix
new file mode 100644
index 000000000000..1fdf401b08d0
--- /dev/null
+++ b/pkgs/applications/office/remarkable-linux-client/default.nix
@@ -0,0 +1,39 @@
+{ mkDerivation, stdenv, fetchurl, glibc, qtbase, qtdeclarative,
+  qtsvg, qtwebsockets, qtquickcontrols, qtquickcontrols2,
+  qtgraphicaleffects, libsForQt512, libGLU, libGL }:
+
+mkDerivation rec {
+  pname = "reMarkable-linux-client";
+  version = "unstable-2017-10-27";
+
+  src = fetchurl {
+    url = "https://remarkable.engineering/remarkable-linux-client-0.0.5-16-1408-g7eca2b66.tgz";
+    sha256 = "1305scjyi4b1wh4vr8ccszz11dvgwyka9hivyzv5j8ynqsnij58s";
+  };
+
+  buildInputs = [ stdenv.cc.cc.lib libGLU libGL libsForQt512.karchive
+                  qtbase qtdeclarative qtsvg qtbase qtwebsockets
+                  qtquickcontrols qtquickcontrols2 qtgraphicaleffects ];
+
+  installPhase = ''
+    mkdir -p $out/{bin,lib}
+    cp reMarkable $out/bin
+    cp libpdfium.so.1 $out/lib
+
+    patchelf --set-interpreter \
+      "${glibc}/lib/ld-linux-x86-64.so.2" \
+      "$out/bin/reMarkable"
+
+    patchelf \
+      --set-rpath \
+      "$out/lib:${libsForQt512.karchive}/lib:${qtdeclarative}/lib:${qtsvg}/lib:${qtbase.out}/lib:${qtwebsockets}/lib:${libGLU}/lib:${stdenv.cc.cc.lib}/lib:${libGL}/lib" \
+      "$out/bin/reMarkable"
+  '';
+  meta = with stdenv.lib; {
+    description = "Linux client for interacting with reMarkable cloud";
+    homepage = "https://remarkable.engineering";
+    license = licenses.unfree; # no source or license in tarball
+    maintainers = with maintainers; [ siraben ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0ffd9d20d2e..cca067bab78b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6977,6 +6977,8 @@ in
 
   reftools = callPackage ../development/tools/reftools { };
 
+  remarkable-linux-client = qt5.callPackage ../applications/office/remarkable-linux-client { };
+
   reposurgeon = callPackage ../applications/version-management/reposurgeon { };
 
   reptyr = callPackage ../os-specific/linux/reptyr {};

From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] festival: init at 2.5.0
Date: Fri, 19 Jun 2020 07:41:51 +0000
Message-ID: <91083.patch.a1cc396214f0@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/a1cc396214f0d69e75ad42791ec5f6768cd7fa3d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/festival/default.nix | 62 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/applications/audio/festival/default.nix

diff --git a/pkgs/applications/audio/festival/default.nix b/pkgs/applications/audio/festival/default.nix
new file mode 100644
index 000000000000..eba820cc4a2c
--- /dev/null
+++ b/pkgs/applications/audio/festival/default.nix
@@ -0,0 +1,62 @@
+{ stdenv
+, fetchurl
+, speech-tools
+, autoreconfHook
+, alsaLib
+, ncurses
+}:
+
+stdenv.mkDerivation rec {
+  pname = "festival";
+  inherit (speech-tools) version;
+
+  srcs =  [
+    (fetchurl {
+      url = "http://festvox.org/packed/festival/${stdenv.lib.versions.majorMinor version}/festival-${version}-release.tar.gz";
+      sha256 = "1d5415nckiv19adxisxfm1l1xxfyw88g87ckkmcr0lhjdd10g42c";
+    })
+    (speech-tools.src)
+  ];
+
+  sourceRoot = "festival";
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    alsaLib
+    ncurses
+  ];
+
+  postPatch = ''
+    find .. -type f | xargs sed -i -e 's!/bin/rm!rm!;s!/usr/bin/printf!printf!'
+    patchShebangs config
+  '';
+
+  preConfigure = ''
+    pushd ../speech_tools
+    autoreconf -fi
+    ./configure
+    make all
+    popd
+  '';
+
+  installPhase = ''
+    mkdir -p "$out"/{bin,lib}
+    for d in bin lib; do
+      for i in ./$d/*; do
+        test "$(basename "$i")" = "Makefile" ||
+          cp -r "$(readlink -f $i)" "$out/$d"
+      done
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Framework for building speech synthesis systems";
+    homepage = "http://www.cstr.ed.ac.uk/projects/festival/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mic92 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65ab2e5c0b8f..b75e8117abb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1816,6 +1816,8 @@ in
 
   fdroidserver = python3Packages.callPackage ../development/tools/fdroidserver { };
 
+  festival = callPackage ../applications/audio/festival { };
+
   filebench = callPackage ../tools/misc/filebench { };
 
   fileshare = callPackage ../servers/fileshare {};

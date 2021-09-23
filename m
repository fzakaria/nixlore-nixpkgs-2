From: "Sorin Iclanzan" <sorin@iclanzan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] roc-toolkit: init at unstable-2021-06-15
Date: Thu, 23 Sep 2021 01:18:10 +0000
Message-ID: <139054.patch.9cfc320df4b0@nixpkgs.nixlore.dev>
In-Reply-To: <139054@nixpkgs.nixlore.dev>
References: <139054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139054/commits/9cfc320df4b0b93bd41216b0070d550f261616a8
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/roc-toolkit/default.nix             | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/audio/roc-toolkit/default.nix

diff --git a/pkgs/applications/audio/roc-toolkit/default.nix b/pkgs/applications/audio/roc-toolkit/default.nix
new file mode 100644
index 000000000000..29cb1d8f2f4f
--- /dev/null
+++ b/pkgs/applications/audio/roc-toolkit/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, scons
+, python
+, ragel
+, gengetopt
+, libuv
+, libpulseaudio
+, libunwind
+, openfec
+, sox
+}:
+
+stdenv.mkDerivation {
+  pname = "roc-toolkit";
+  version = "unstable-2021-06-15";
+
+  src = fetchFromGitHub {
+    owner = "roc-streaming";
+    repo = "roc-toolkit";
+    rev = "c89687330bfce6f4dce79826f7a235b581f2b49d";
+    sha256 = "1j2gqfpsh0hrwrwvanv6b893b9pds93rv7bl7am2050j3jqmfjrw";
+  };
+
+  nativeBuildInputs = [ scons python ragel gengetopt ];
+  buildInputs = [ libuv libpulseaudio libunwind openfec sox ];
+
+  prefixKey = "--prefix=";
+
+  sconsFlags = [
+    "--jobs=1"
+    "--disable-tests"
+    "--disable-doc"
+    "--with-openfec-includes=${openfec}/include/openfec"
+  ];
+
+  meta = with lib; {
+    description = "Toolkit for real-time audio streaming over the network";
+    homepage = "https://roc-streaming.org/";
+    license = licenses.mpl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ iclanzan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1dbfa35b0111..a43cb1896f34 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27117,6 +27117,8 @@ with pkgs;
 
   rkdeveloptool = callPackage ../misc/rkdeveloptool { };
 
+  roc-toolkit = callPackage ../applications/audio/roc-toolkit { };
+
   rofi-unwrapped = callPackage ../applications/misc/rofi {
     autoreconfHook = buildPackages.autoreconfHook269;
   };

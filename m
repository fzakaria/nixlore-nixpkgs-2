From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libcxml: init at 0.17.2
Date: Fri, 05 Nov 2021 00:58:12 +0000
Message-ID: <144680.patch.295ce081ffcc@nixpkgs.nixlore.dev>
In-Reply-To: <144680@nixpkgs.nixlore.dev>
References: <144680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144680/commits/295ce081ffccc9ceb50c2fdc07d3da34519d5567
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libcxml/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/libraries/libcxml/default.nix

diff --git a/pkgs/development/libraries/libcxml/default.nix b/pkgs/development/libraries/libcxml/default.nix
new file mode 100644
index 000000000000..f549551ed153
--- /dev/null
+++ b/pkgs/development/libraries/libcxml/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchpatch
+, wafHook
+, python3
+, pkg-config
+, boost
+, libxmlxx
+, glibmm
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcxml";
+  version = "0.17.2";
+
+  src = fetchurl {
+    url = "https://carlh.net/downloads/libcxml/libcxml-${version}.tar.bz2";
+    sha256 = "0zbl8msz7wvrnjvki1qj02dljj6g038yz7f707bm2cyazj2sn0d9";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/cth103/libcxml/pull/3/commits/dd0ca672a261d3e1d78e8d5cc5382c2e8df75a4e.patch";
+      sha256 = "0ki2nw4q84w8pabfifbqz9z7v5wsd4wvza7x6pppk97giji2960k";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace wscript \
+      --replace "this_version = " "this_version = 'v${version}' #" \
+      --replace "last_version = " "last_version = 'v${version}' #"
+  '';
+
+  enableParallelBuilding = true;
+
+  propagatedBuildInputs = [
+    libxmlxx
+    glibmm
+  ];
+
+  buildInputs = [
+    boost
+    libxmlxx
+  ];
+
+  nativeBuildInputs = [
+    wafHook
+    python3
+    pkg-config
+  ];
+
+  meta = with lib; {
+    description = "A slightly tidier C++ API for parsing XML.";
+    homepage = "https://carlh.net/libcxml";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ lukegb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 155daca5916d..e7d99eb8c236 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17607,6 +17607,8 @@ with pkgs;
 
   libcutl = callPackage ../development/libraries/libcutl { };
 
+  libcxml = callPackage ../development/libraries/libcxml { };
+
   libdaemon = callPackage ../development/libraries/libdaemon { };
 
   libdap = callPackage ../development/libraries/libdap { };

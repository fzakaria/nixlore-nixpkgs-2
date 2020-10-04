From: "Evgeny Zemtsov" <eze@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] iconnconfig: init at 0.5.2-beta
Date: Sun, 04 Oct 2020 22:49:20 +0000
Message-ID: <99598.patch.cf74d0bdc94f@nixpkgs.nixlore.dev>
In-Reply-To: <99598@nixpkgs.nixlore.dev>
References: <99598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99598/commits/cf74d0bdc94f1aed8df0332dbdef82029734143f
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/iconnconfig/default.nix             | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/audio/iconnconfig/default.nix

diff --git a/pkgs/applications/audio/iconnconfig/default.nix b/pkgs/applications/audio/iconnconfig/default.nix
new file mode 100644
index 000000000000..2ef16448389b
--- /dev/null
+++ b/pkgs/applications/audio/iconnconfig/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, mkDerivation
+, fetchgit
+, qmake
+, alsaLib
+, libusb1
+}:
+
+mkDerivation rec {
+  pname = "IConnConfig";
+  version = "0.5.2-beta";
+  src = fetchgit {
+    url = "https://codeberg.org/dehnhardt/IConnConfig";
+    rev = "v${version}";
+    sha256 = "10g0cgqkpqgwnbjdndhmyk4h680kbmlws3mc678fmgjy75qvbfmj";
+  };
+
+  PKControls = fetchgit {
+    url = "https://codeberg.org/dehnhardt/PKControls.git";
+    rev = "f49a0105b65c19e3f63962a1e242839be15bc6b6";
+    sha256 = "1n6lkqy9ihqffs1s2ihdzzhk7dxi1cjj4igs3m00m8h0b5g78gga";
+  };
+
+  sourceRoot = "source/iconnconfig";
+
+  unpackPhase = ''
+    mkdir -p ${sourceRoot} source/PKControls
+    cp -r ${src}/* ${sourceRoot}
+    cp -r ${PKControls}/* source/PKControls
+  '';
+
+  nativeBuildInputs = [ qmake ];
+  buildInputs = [ alsaLib libusb1 ];
+
+  qmakeFlags = [ "iConnConfig.pro" "CONFIG+=build_deb" ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://codeberg.org/dehnhardt/IConnConfig";
+    description = "Linux based configuration utility for IConnectivity interfaces";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ezemtsov ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94e18adbc2a5..657e947dd2ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27488,6 +27488,8 @@ in
 
   utsushi = callPackage ../misc/drivers/utsushi { };
 
+  iconnconfig = libsForQt5.callPackage ../applications/audio/iconnconfig { };
+
   idsk = callPackage ../tools/filesystems/idsk { };
 
   logtop = callPackage ../tools/misc/logtop { };

From: "snicket2100" <57048005+snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmbusmeters: init at 1.12.0
Date: Thu, 06 Apr 2023 19:03:33 +0000
Message-ID: <225032.patch.0823a787a739@nixpkgs.nixlore.dev>
In-Reply-To: <225032@nixpkgs.nixlore.dev>
References: <225032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225032/commits/0823a787a739767d1d012c057bad2e4f331d645e
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radio/wmbusmeters/default.nix             | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/radio/wmbusmeters/default.nix

diff --git a/pkgs/applications/radio/wmbusmeters/default.nix b/pkgs/applications/radio/wmbusmeters/default.nix
new file mode 100644
index 000000000000..988bde3378c6
--- /dev/null
+++ b/pkgs/applications/radio/wmbusmeters/default.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, fetchFromGitHub
+, bash, libusb1, ncurses, rtl-sdr
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.12.0";
+  pname = "wmbusmeters";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-3y9YTUXfFyZ4PqG4refwBhdnuHAp3FcEcDEQ/BVtT/U";
+  };
+
+  buildInputs = [ libusb1 ncurses rtl-sdr ];
+
+  makeFlags = [
+    "COMMIT_HASH="
+    "TAG=${version}"
+    "BRANCH="
+    "CHANGES="
+  ];
+
+  preBuild = ''
+    substituteInPlace scripts/*.sh \
+      --replace "#!/bin/bash" "#!${bash}/bin/bash"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/man/man1
+
+    cp build/wmbusmeters build/wmbusmeters-admin $out/bin
+    ln -s wmbusmeters $out/bin/wmbusmetersd
+
+    gzip -v9 -n -c wmbusmeters.1 >$out/share/man/man1/wmbusmeters.1.gz
+    gzip -v9 -n -c wmbusmeters-admin.1 >$out/share/man/man1/wmbusmeters-admin.1.gz
+    ln -s wmbusmeters.1.gz $out/share/man/man1/wmbusmetersd.1.gz
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Acquires utility meter readings from wired M-BUS or wireless WM-BUS meters";
+    homepage = "https://github.com/wmbusmeters/wmbusmeters";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ snicket2100 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a12e29e91d45..b4855e71cf8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34668,6 +34668,8 @@ with pkgs;
 
   wllvm = callPackage  ../development/tools/wllvm { };
 
+  wmbusmeters = callPackage ../applications/radio/wmbusmeters { };
+
   wmname = callPackage ../applications/misc/wmname { };
 
   wmctrl = callPackage ../tools/X11/wmctrl { };

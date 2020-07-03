From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] g810-led: init at 0.4.2
Date: Fri, 03 Jul 2020 02:06:22 +0000
Message-ID: <92119.patch.5be3578ed222@nixpkgs.nixlore.dev>
In-Reply-To: <92119@nixpkgs.nixlore.dev>
References: <92119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92119/commits/5be3578ed222057942ab3e973d8a1b811bea7bad
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/g810-led/default.nix  | 45 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/misc/g810-led/default.nix

diff --git a/pkgs/misc/g810-led/default.nix b/pkgs/misc/g810-led/default.nix
new file mode 100644
index 000000000000..65eeeb1126d0
--- /dev/null
+++ b/pkgs/misc/g810-led/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchFromGitHub, hidapi
+, profile ? "/etc/g810-led/profile"
+}:
+
+stdenv.mkDerivation rec {
+  pname = "g810-led";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "MatMoul";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1ymkp7i7nc1ig2r19wz0pcxfnpawkjkgq7vrz6801xz428cqwmhl";
+  };
+
+  buildInputs = [ hidapi ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D bin/g810-led $out/bin/g810-led
+    ln -s \./g810-led $out/bin/g213-led
+    ln -s \./g810-led $out/bin/g410-led
+    ln -s \./g810-led $out/bin/g413-led
+    ln -s \./g810-led $out/bin/g512-led
+    ln -s \./g810-led $out/bin/g513-led
+    ln -s \./g810-led $out/bin/g610-led
+    ln -s \./g810-led $out/bin/g815-led
+    ln -s \./g810-led $out/bin/g910-led
+    ln -s \./g810-led $out/bin/gpro-led
+
+    substituteInPlace udev/g810-led.rules \
+      --replace "/usr" $out \
+      --replace "/etc/g810-led/profile" "${profile}"
+    install -D udev/g810-led.rules $out/etc/udev/rules.d/90-g810-led.rules
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Linux LED controller for Logitech G213, G410, G413, G512, G513, G610, G810, G815, G910 and GPRO Keyboards";
+    inherit (src.meta) homepage;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ samuelgrf ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4871dc63da0..d268e21fb22a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26035,6 +26035,8 @@ in
 
   fuse-emulator = callPackage ../misc/emulators/fuse-emulator {};
 
+  g810-led = callPackage ../misc/g810-led { };
+
   gajim = callPackage ../applications/networking/instant-messengers/gajim {
     inherit (gst_all_1) gstreamer gst-plugins-base gst-libav gst-plugins-ugly;
   };

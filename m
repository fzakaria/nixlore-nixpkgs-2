From: "geri1701" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxedo-touchpad-switch: init at 1.0.7
Date: Sun, 30 Apr 2023 16:15:24 +0000
Message-ID: <229145.patch.9d079db91725@nixpkgs.nixlore.dev>
In-Reply-To: <229145@nixpkgs.nixlore.dev>
References: <229145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229145/commits/9d079db91725c5b615fc56f7aa1fa47d9df3e830
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix

Co-authored-by: figsoda <figsoda@pm.me>
---
 .../tuxedo-touchpad-switch/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix

diff --git a/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix b/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix
new file mode 100644
index 000000000000..6a6b0de8922b
--- /dev/null
+++ b/pkgs/misc/drivers/tuxedo-touchpad-switch/default.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, glib, udev }:
+
+stdenv.mkDerivation rec {
+  pname = "tuxedo-touchpad-switch";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "tuxedocomputers";
+    repo = "tuxedo-touchpad-switch";
+    rev = "v${version}";
+    sha256 = "sha256-6it84mQkTGko5uiqdWRmgwfpQnNLK+14J7YCC2Ni98k=";
+  };
+
+  nativeBuildInputs = [ pkg-config cmake ];
+  buildInputs = [ glib udev ];
+
+  # default install target assumes FHS paths
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 tuxedo-touchpad-switch -t $out/bin
+    install -Dm444 ../res/99-tuxedo-touchpad-switch.rules -t $out/lib/udev/rules.d
+    install -Dm444 ../res/tuxedo-touchpad-switch-lockfile -t $out/etc
+    install -Dm444 ../res/tuxedo-touchpad-switch.desktop -t $out/share/gdm/greeter/autostart
+    install -Dm444 ../res/tuxedo-touchpad-switch.desktop -t $out/etc/xdg/autostart
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A Driver to enable and disable the touchpads on TongFang/Uniwill laptops";
+    homepage = "https://github.com/tuxedocomputers/tuxedo-touchpad-switch";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ geri1701 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bfebbf56bd3..ea8823b194a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38440,6 +38440,8 @@ with pkgs;
 
   epson-workforce-635-nx625-series = callPackage ../misc/drivers/epson-workforce-635-nx625-series { };
 
+  tuxedo-touchpad-switch = callPackage ../misc/drivers/tuxedo-touchpad-switch { };
+
   foomatic-db = callPackage ../misc/cups/drivers/foomatic-db { };
   foomatic-db-engine = callPackage ../misc/cups/drivers/foomatic-db-engine { };
   foomatic-db-nonfree = callPackage ../misc/cups/drivers/foomatic-db-nonfree { };

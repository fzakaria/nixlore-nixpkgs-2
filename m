From: "Rasmus Thomsen" <oss@cogitri.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] asusctl: init at 4.0.7
Date: Mon, 29 Nov 2021 00:26:53 +0000
Message-ID: <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786/commits/aeb936593cc35aae21112053b7e14cf47b9b9ffa
X-GitHub-Login: Cogitri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/asusctl/configdir.patch | 28 ++++++++++++
 pkgs/tools/misc/asusctl/default.nix     | 60 +++++++++++++++++++++++++
 pkgs/tools/misc/asusctl/service.patch   | 27 +++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 4 files changed, 117 insertions(+)
 create mode 100644 pkgs/tools/misc/asusctl/configdir.patch
 create mode 100644 pkgs/tools/misc/asusctl/default.nix
 create mode 100644 pkgs/tools/misc/asusctl/service.patch

diff --git a/pkgs/tools/misc/asusctl/configdir.patch b/pkgs/tools/misc/asusctl/configdir.patch
new file mode 100644
index 000000000000..21a12566e98d
--- /dev/null
+++ b/pkgs/tools/misc/asusctl/configdir.patch
@@ -0,0 +1,28 @@
+--- a/Makefile.orig	2021-11-29 00:22:46.454145181 +0100
++++ b/Makefile	2021-11-29 00:24:30.114458569 +0100
+@@ -10,6 +10,7 @@
+ datarootdir = $(prefix)/share
+ libdir = $(exec_prefix)/lib
+ zshcpl = $(datarootdir)/zsh/site-functions
++configdir = /etc
+ 
+ BIN_C := asusctl
+ BIN_D := asusd
+@@ -45,7 +46,7 @@
+ 	$(INSTALL_PROGRAM) "./target/release/$(BIN_N)" "$(DESTDIR)$(bindir)/$(BIN_N)"
+ 
+ 	$(INSTALL_DATA) "./data/$(BIN_D).rules" "$(DESTDIR)$(libdir)/udev/rules.d/99-$(BIN_D).rules"
+-	$(INSTALL_DATA) "./data/$(LEDCFG)" "$(DESTDIR)/etc/asusd/$(LEDCFG)"
++	$(INSTALL_DATA) "./data/$(LEDCFG)" "$(DESTDIR)/$(configdir)/asusd/$(LEDCFG)"
+ 	$(INSTALL_DATA) "./data/$(BIN_D).conf" "$(DESTDIR)$(datarootdir)/dbus-1/system.d/$(BIN_D).conf"
+ 
+ 	$(INSTALL_DATA) "./data/$(BIN_D).service" "$(DESTDIR)$(libdir)/systemd/system/$(BIN_D).service"
+@@ -72,7 +73,7 @@
+ 	rm -f "$(DESTDIR)$(bindir)/$(BIN_D)"
+ 	rm -f "$(DESTDIR)$(bindir)/$(BIN_N)"
+ 	rm -f "$(DESTDIR)$(libdir)/udev/rules.d/99-$(BIN_D).rules"
+-	rm -f "$(DESTDIR)/etc/asusd/$(LEDCFG)"
++	rm -f "$(DESTDIR)/$(configdir)/asusd/$(LEDCFG)"
+ 	rm -f "$(DESTDIR)$(datarootdir)/dbus-1/system.d/$(BIN_D).conf"
+ 	rm -f "$(DESTDIR)$(libdir)/systemd/system/$(BIN_D).service"
+ 	rm -r "$(DESTDIR)$(libdir)/systemd/user/$(BIN_N).service"
diff --git a/pkgs/tools/misc/asusctl/default.nix b/pkgs/tools/misc/asusctl/default.nix
new file mode 100644
index 000000000000..ac8dc45326bd
--- /dev/null
+++ b/pkgs/tools/misc/asusctl/default.nix
@@ -0,0 +1,60 @@
+{ lib, rustPlatform, fetchFromGitLab, pkg-config, udev, coreutils, systemd }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "asusctl";
+  version = "4.0.7";
+
+  src = fetchFromGitLab {
+    owner = "asus-linux";
+    repo = pname;
+    rev = version;
+    sha256 = "13x1g6n5qrwblcyzjzsshvar2h7himryhzg6hnjx7jrkq7wlw1m4";
+  };
+
+  patches = [
+    ./configdir.patch
+    ./service.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace daemon/src/laptops.rs \
+      --replace /etc $out/etc
+
+    for file in daemon/src/*.rs daemon/src/**/*.rs; do
+      substituteInPlace $file \
+        --replace \"/etc \"/var/lib \
+        --replace /usr $out
+    done
+
+    for file in data/*.service; do
+      substituteInPlace $file \
+        --replace /usr/bin/sleep ${coreutils}/bin/sleep \
+        --replace =/bin/sleep =${coreutils}/bin/sleep \
+        --replace =/bin/mkdir =${coreutils}/bin/mkdir \
+        --replace /usr/bin $out/bin
+    done
+
+    substituteInPlace data/asusd.rules \
+      --replace systemctl ${systemd}/bin/systemctl
+  '';
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ udev ];
+
+  cargoHash = "sha256-bFfO6UAje+Wmcfi85IGgzK0GmE16dJxb8xDlcFHrX+M=";
+
+  # Use default phases since the build scripts install systemd services, udev rules, ... too
+  makeFlags = [ "prefix=${placeholder "out"}" "configdir=${placeholder "out"}/etc" ];
+  buildPhase = "buildPhase";
+  installPhase = "installPhase";
+
+  # Need to run on an actual Asus laptop
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A utility for Linux to control many aspects of various ASUS laptops";
+    homepage = "https://gitlab.com/asus-linux/asusctl";
+    license = licenses.mpl20;
+    maintainers = [ maintainers.Cogitri ];
+  };
+}
diff --git a/pkgs/tools/misc/asusctl/service.patch b/pkgs/tools/misc/asusctl/service.patch
new file mode 100644
index 000000000000..1221cfe8e814
--- /dev/null
+++ b/pkgs/tools/misc/asusctl/service.patch
@@ -0,0 +1,27 @@
+diff --git a/data/asusd.service b/data/asusd.service
+index 9f0ee84..66add89 100644
+--- a/data/asusd.service
++++ b/data/asusd.service
+@@ -1,16 +1,18 @@
+ [Unit]
+ Description=ASUS Notebook Control
+-StartLimitInterval=200
++StartLimitInterval=0
+ StartLimitBurst=2
+ Before=multi-user.target
++After=supergfxd.service
++Requires=supergfxd.service
+ 
+ [Service]
+ Environment=IS_SERVICE=1
+-ExecStartPre=/bin/sleep 2
+ ExecStart=/usr/bin/asusd
++StateDirectory=asusd
+ Restart=on-failure
+ Restart=always
+-RestartSec=1
++RestartSec=4
+ Type=dbus
+ BusName=org.asuslinux.Daemon
+ SELinuxContext=system_u:system_r:unconfined_t:s0
++
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d46b6dcc3ee2..c285491d1d2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -239,6 +239,8 @@ with pkgs;
 
   astrolog = callPackage ../applications/science/astronomy/astrolog { };
 
+  asusctl = callPackage ../tools/misc/asusctl { } ;
+
   atkinson-hyperlegible = callPackage ../data/fonts/atkinson-hyperlegible { };
 
   atuin = callPackage ../tools/misc/atuin {

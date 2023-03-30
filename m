From: "Hugh O'Brien" <git@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powertop-unstable: init at unstable-2023-04-03
Date: Thu, 30 Mar 2023 00:15:47 +0000
Message-ID: <223822.patch.29b5541c23ab@nixpkgs.nixlore.dev>
In-Reply-To: <223822@nixpkgs.nixlore.dev>
References: <223822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223822/commits/29b5541c23aba977e4d27b081fac68219585b88d
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/powertop-unstable/default.nix       | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/os-specific/linux/powertop-unstable/default.nix

diff --git a/pkgs/os-specific/linux/powertop-unstable/default.nix b/pkgs/os-specific/linux/powertop-unstable/default.nix
new file mode 100644
index 000000000000..cbe3b4497a25
--- /dev/null
+++ b/pkgs/os-specific/linux/powertop-unstable/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gettext
+, libnl
+, libtraceevent
+, libtracefs
+, ncurses
+, pciutils
+, pkg-config
+, zlib
+, autoreconfHook
+, autoconf-archive
+, nix-update-script
+, testers
+, powertop
+}:
+
+stdenv.mkDerivation rec {
+  pname = "powertop-unstable";
+  baseVersion = "2.15";
+  version = "2023-04-03";
+
+  src = fetchFromGitHub {
+    owner = "fenrus75";
+    repo = pname;
+    rev = "b6d1569203f32ec1c2aaa065d05961c552a76a6f";
+    hash = "sha256-JUqzyYyv2zi3UpuSnvjiJwecp9yYomlif6kla1wv7ZM=";
+  };
+
+  outputs = [ "out" "man" ];
+
+  nativeBuildInputs = [ pkg-config autoreconfHook autoconf-archive ];
+  buildInputs = [ gettext libnl libtraceevent libtracefs ncurses pciutils zlib ];
+
+  postPatch = ''
+    substituteInPlace configure.ac --replace "[powertop], [${baseVersion}]" "[powertop], [${version}]"
+    substituteInPlace src/main.cpp --replace "/sbin/modprobe" "modprobe"
+    substituteInPlace src/calibrate/calibrate.cpp --replace "/usr/bin/xset" "xset"
+    substituteInPlace src/tuning/bluetooth.cpp --replace "/usr/bin/hcitool" "hcitool"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = powertop;
+      command = "powertop --version";
+      inherit version;
+    };
+  };
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    changelog = "https://github.com/fenrus75/powertop/releases/tag/v${baseVersion}";
+    description = "Analyze power consumption on Intel-based laptops";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ fpletz anthonyroussel hughobrien ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61947c4afdf0..7a7517516173 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26973,6 +26973,8 @@ with pkgs;
 
   powertop = callPackage ../os-specific/linux/powertop { };
 
+  powertop-unstable = callPackage ../os-specific/linux/powertop-unstable { };
+
   pps-tools = callPackage ../os-specific/linux/pps-tools { };
 
   prayer = callPackage ../servers/prayer { };

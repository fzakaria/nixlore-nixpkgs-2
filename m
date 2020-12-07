From: "ishan" <ishan365.ia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] wf-config: init at 0.6.0
Date: Mon, 07 Dec 2020 01:54:41 +0000
Message-ID: <106129.patch.17de91bee1aa@nixpkgs.nixlore.dev>
In-Reply-To: <106129@nixpkgs.nixlore.dev>
References: <106129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106129/commits/17de91bee1aa1ed15b8b25c5a06854bf2aeb3552
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/wfconfig/default.nix            | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/wfconfig/default.nix

diff --git a/pkgs/development/libraries/wfconfig/default.nix b/pkgs/development/libraries/wfconfig/default.nix
new file mode 100644
index 000000000000..e645b0f11bdb
--- /dev/null
+++ b/pkgs/development/libraries/wfconfig/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub
+, glm, libxml2, libevdev
+, meson, pkg-config, ninja
+}:
+
+
+stdenv.mkDerivation rec {
+  pname = "wf-config";
+  version = "ec865db3cf932f530adbdd1ea8d1e5b00d25f7a9";
+
+  src = fetchFromGitHub {
+    owner = "ammen99";
+    repo = "wf-config";
+    rev = version;
+    sha256 = "sha256-JSWdr+Q7kNByKMd6nB3ep/7U87hMSWqgbhYRFGP7Lqw=";
+  };
+
+  nativeBuildInputs = [ pkg-config meson ninja ];
+
+  buildInputs = [
+    glm
+    libxml2
+    libevdev
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "A library for managing configuration files, written for wayfire";
+    homepage    = "https://wayfire.org/";
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ ishan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 184632f49246..55b4226e4a67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15480,6 +15480,8 @@ in
 
   qt5ct = libsForQt5.callPackage ../tools/misc/qt5ct { };
 
+  wf-config = callPackage ../development/libraries/wfconfig {};
+
   mkLibsForQt5 = self: with self; {
 
     ### KDE FRAMEWORKS
@@ -24633,6 +24635,10 @@ in
   way-cooler = throw ("way-cooler is abandoned by its author: " +
     "https://way-cooler.org/blog/2020/01/09/way-cooler-post-mortem.html");
 
+  wayfire = callPackage ../applications/window-managers/wayfire {};
+  wcm = callPackage ../applications/window-managers/wayfire/wcm {};
+  wf-shell = callPackage ../applications/window-managers/wayfire/wfshell {};
+
   waypipe = callPackage ../applications/networking/remote/waypipe { };
 
   wayv = callPackage ../tools/X11/wayv {};

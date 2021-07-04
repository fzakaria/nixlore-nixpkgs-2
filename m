From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networking/eg25-manager: init at 0.3.0
Date: Sun, 04 Jul 2021 10:06:35 +0000
Message-ID: <129229.patch.91be46f48fdc@nixpkgs.nixlore.dev>
In-Reply-To: <129229@nixpkgs.nixlore.dev>
References: <129229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129229/commits/91be46f48fdca8b0f877734ea57167c992317b29
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/eg25-manager/default.nix       | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/networking/eg25-manager/default.nix

diff --git a/pkgs/applications/networking/eg25-manager/default.nix b/pkgs/applications/networking/eg25-manager/default.nix
new file mode 100644
index 000000000000..2cc6d99a4326
--- /dev/null
+++ b/pkgs/applications/networking/eg25-manager/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, glib
+, glibmm
+, libgpiod
+, libgudev
+, libusb
+}:
+
+stdenv.mkDerivation rec {
+  pname = "eg25-manager";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    group = "mobian1";
+    owner = "devices";
+    repo = pname;
+    rev = version;
+    sha256 = "077i4z0w8589m5r0ffvwa13p7c1vvqdwcs2gkrlbx40yiv6x2wnr";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    glibmm
+    libgpiod
+    libgudev
+    libusb
+  ];
+
+  meta = with lib; {
+    description = "Manager daemon for the Quectel EG25 mobile broadband modem";
+    homepage = "https://gitlab.com/mobian1/devices/eg25-manager";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ tomfitzhenry ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38969dc50f71..cba520e4d611 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2564,6 +2564,8 @@ in
 
   eddy = libsForQt5.callPackage ../applications/graphics/eddy { };
 
+  eg25-manager = callPackage ../applications/networking/eg25-manager { };
+
   eggdrop = callPackage ../tools/networking/eggdrop { };
 
   eksctl = callPackage ../tools/admin/eksctl { };

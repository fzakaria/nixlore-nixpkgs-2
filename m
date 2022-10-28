From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-active-window-control: init at 1.1.0
Date: Fri, 28 Oct 2022 21:01:56 +0000
Message-ID: <198347.patch.0e15afebae89@nixpkgs.nixlore.dev>
In-Reply-To: <198347@nixpkgs.nixlore.dev>
References: <198347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198347/commits/0e15afebae898892b87674f02a32d663163144f0
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-active-window-control/default.nix  | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/misc/plasma-active-window-control/default.nix

diff --git a/pkgs/applications/misc/plasma-active-window-control/default.nix b/pkgs/applications/misc/plasma-active-window-control/default.nix
new file mode 100644
index 000000000000..01bf81cdb06d
--- /dev/null
+++ b/pkgs/applications/misc/plasma-active-window-control/default.nix
@@ -0,0 +1,31 @@
+{ mkDerivation, extra-cmake-modules, plasma-framework, qtx11extras, fetchFromGitLab, lib, cmake, qtbase, libSM }:
+
+mkDerivation rec {
+  version = "1.1.0";
+  pname = "plasma-active-window-control";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "plasma";
+    repo = pname;
+    rev = "c36e51c0e3a809ab166b619f130dcf20c8d5f61c";
+    sha256 = "sha256-6hF7ppY9LyLsborsC3iBCmhE/EucGG7en2TeomjdVkQ=";
+  };
+
+  buildInputs = [
+    plasma-framework
+    qtbase
+    qtx11extras
+    libSM
+  ];
+
+  nativeBuildInputs = [cmake extra-cmake-modules];
+
+  meta = with lib; {
+    description = "Active Window Control applet for the Plasma Desktop ";
+    homepage = "https://invent.kde.org/plasma/plasma-active-window-control";
+    license = licenses.gpl2Only or licenses.gpl3Only;
+    maintainers = with maintainers; [ icewind1991 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05182417be43..4feb117cfe85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34849,6 +34849,8 @@ with pkgs;
 
   xfce = recurseIntoAttrs (callPackage ../desktops/xfce { });
 
+  plasma-active-window-control = libsForQt5.callPackage ../applications/misc/plasma-active-window-control { };
+
   plasma-applet-volumewin7mixer = libsForQt5.callPackage ../applications/misc/plasma-applet-volumewin7mixer { };
 
   plasma-theme-switcher = libsForQt5.callPackage ../applications/misc/plasma-theme-switcher {};

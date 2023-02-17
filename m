From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] budgie.budgie-desktop-view: init at 1.2.1
Date: Fri, 17 Feb 2023 03:06:24 +0000
Message-ID: <216737.patch.db9b8f62b874@nixpkgs.nixlore.dev>
In-Reply-To: <216737@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737/commits/db9b8f62b87466a08f0d92df2677db9849ddd025
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 .../budgie/budgie-desktop-view/default.nix    | 53 +++++++++++++++++++
 pkgs/desktops/budgie/default.nix              |  1 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/desktops/budgie/budgie-desktop-view/default.nix

diff --git a/pkgs/desktops/budgie/budgie-desktop-view/default.nix b/pkgs/desktops/budgie/budgie-desktop-view/default.nix
new file mode 100644
index 000000000000..7faf261747ca
--- /dev/null
+++ b/pkgs/desktops/budgie/budgie-desktop-view/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, desktop-file-utils
+, glib
+, gtk3
+, intltool
+, meson
+, ninja
+, pkg-config
+, vala
+, wrapGAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "budgie-desktop-view";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "BuddiesOfBudgie";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-USsySJuDov2oe9UXyzACBAyYIRLKSXOMXdia8Ix/8TE=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    intltool
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+  ];
+
+  preInstall = ''
+    substituteInPlace ../scripts/mesonPostInstall.sh --replace "update-desktop-database -q" "update-desktop-database $out/share/applications"
+  '';
+
+  meta = with lib; {
+    description = "The official Budgie desktop icons application/implementation";
+    homepage = "https://github.com/BuddiesOfBudgie/budgie-desktop-view";
+    mainProgram = "org.buddiesofbudgie.budgie-desktop-view";
+    platforms = platforms.linux;
+    maintainers = [ maintainers.federicoschonborn ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index 926784295fb5..e188af785ab3 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -2,5 +2,6 @@
 
 lib.makeScope pkgs.newScope (self: with self; {
   budgie-desktop = callPackage ./budgie-desktop { };
+  budgie-desktop-view = callPackage ./budgie-desktop-view { };
   budgie-screensaver = callPackage ./budgie-screensaver { };
 })

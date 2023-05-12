From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] budgiePlugins.budgie-user-indicator-redux: init at 1.0.1
Date: Fri, 12 May 2023 00:18:57 +0000
Message-ID: <231378.patch.813b23d9f155@nixpkgs.nixlore.dev>
In-Reply-To: <231378@nixpkgs.nixlore.dev>
References: <231378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231378/commits/813b23d9f155a11f37edf006b741b0e837f156c4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 .../budgie-user-indicator-redux/default.nix   | 53 +++++++++++++++++++
 pkgs/desktops/budgie/plugins/default.nix      |  1 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix

diff --git a/pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix b/pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix
new file mode 100644
index 000000000000..0d031dbaeb5a
--- /dev/null
+++ b/pkgs/desktops/budgie/plugins/budgie-user-indicator-redux/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, accountsservice
+, budgie
+, gtk3
+, intltool
+, libgee
+, libpeas
+, meson
+, ninja
+, pkg-config
+, sassc
+, vala
+}:
+
+stdenv.mkDerivation rec {
+  pname = "budgie-user-indicator-redux";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "EbonJaeger";
+    repo = "budgie-user-indicator-redux";
+    rev = "v${version}";
+    hash = "sha256-HGfcNlkIQD9nNzHm97LpNz3smYwDhxu4EArPo6msahI=";
+  };
+
+  nativeBuildInputs = [
+    intltool
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    accountsservice
+    budgie.budgie-desktop
+    gtk3
+    libgee
+    libpeas
+    sassc
+  ];
+
+  meta = with lib; {
+    description = "Manage your user session from the Budgie panel";
+    homepage = "https://github.com/EbonJaeger/budgie-user-indicator-redux";
+    changelog = "https://github.com/EbonJaeger/budgie-user-indicator-redux/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.federicoschonborn ];
+  };
+}
diff --git a/pkgs/desktops/budgie/plugins/default.nix b/pkgs/desktops/budgie/plugins/default.nix
index 290618e9924d..e096802b6600 100644
--- a/pkgs/desktops/budgie/plugins/default.nix
+++ b/pkgs/desktops/budgie/plugins/default.nix
@@ -1,3 +1,4 @@
 { callPackage }: {
   budgie-analogue-clock-applet = callPackage ./budgie-analogue-clock-applet { };
+  budgie-user-indicator-redux = callPackage ./budgie-user-indicator-redux { };
 }

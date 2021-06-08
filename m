From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <mcsinyx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diodon: init at 1.11.0
Date: Tue, 08 Jun 2021 10:01:05 +0000
Message-ID: <126190.patch.439fac61ecaf@nixpkgs.nixlore.dev>
In-Reply-To: <126190@nixpkgs.nixlore.dev>
References: <126190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126190/commits/439fac61ecafdbf937257646da85052441d5d017
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/diodon/default.nix | 34 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/misc/diodon/default.nix

diff --git a/pkgs/applications/misc/diodon/default.nix b/pkgs/applications/misc/diodon/default.nix
new file mode 100644
index 000000000000..f3c9e0a3e454
--- /dev/null
+++ b/pkgs/applications/misc/diodon/default.nix
@@ -0,0 +1,34 @@
+{ fetchFromGitHub, lib, stdenv
+, desktop-file-utils, meson, ninja, pkg-config, vala, wrapGAppsHook, xvfb-run
+, gtk3, libXtst, libpeas, zeitgeist
+, appindicatorSupport ? false, libayatana-appindicator }:
+
+stdenv.mkDerivation rec {
+  pname = "diodon";
+  version = "1.11.0";
+
+  src = fetchFromGitHub {
+    owner = "diodon-dev";
+    repo = pname;
+    rev = version;
+    sha256 = "1sa38v3lfb95m4f6ngc7zw1mm8ay3h4m3n11dqfn6vx9dwdbx215";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils meson ninja pkg-config vala wrapGAppsHook xvfb-run
+  ];
+  buildInputs = [
+    gtk3 libXtst libpeas zeitgeist
+  ] ++ lib.optionals appindicatorSupport [ libayatana-appindicator ];
+  mesonFlags = lib.optionals (!appindicatorSupport) [
+    "-Ddisable-indicator-plugin=true"
+  ];
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "Integrated clipboard manager for the Gnome/Unity desktop";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ McSinyx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 32e7367bef4a..1d4df2634e5f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23158,6 +23158,8 @@ in
     inherit (pkgs.gnome2) libart_lgpl libgnomeui;
   };
 
+  diodon = callPackage ../applications/misc/diodon { };
+
   direwolf = callPackage ../applications/radio/direwolf { };
 
   dirt = callPackage ../applications/audio/dirt {};

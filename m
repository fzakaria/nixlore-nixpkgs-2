From: "Aden Seaman" <aden@seamanfamily.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] davical: init at 1.1.10
Date: Sat, 01 May 2021 16:30:59 +0000
Message-ID: <121406.patch.47c0dee3f90c@nixpkgs.nixlore.dev>
In-Reply-To: <121406@nixpkgs.nixlore.dev>
References: <121406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406/commits/47c0dee3f90caf8a9e82dc0162a38d30333cef50
X-GitHub-Login: adenseaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes the AWL package at version 0.62 that is only used by DAViCal
---
 pkgs/servers/web-apps/davical/awl.nix     | 33 +++++++++++++++++
 pkgs/servers/web-apps/davical/default.nix | 43 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 78 insertions(+)
 create mode 100644 pkgs/servers/web-apps/davical/awl.nix
 create mode 100644 pkgs/servers/web-apps/davical/default.nix

diff --git a/pkgs/servers/web-apps/davical/awl.nix b/pkgs/servers/web-apps/davical/awl.nix
new file mode 100644
index 000000000000..e336df83382b
--- /dev/null
+++ b/pkgs/servers/web-apps/davical/awl.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib, gettext, fetchFromGitLab }:
+
+stdenv.mkDerivation rec {
+  version = "0.62";
+  pname = "awl";
+
+  src = fetchFromGitLab {
+    owner = "davical-project";
+    repo = "awl";
+    rev = "r${version}";
+    sha256 = "0nm0vx7invs5fplgb7c70xyww6729l1vrzq93sql1qwmdmjy34zw";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/awl
+    cp -r * $out/share/awl
+
+    runHook postInstall
+  '';
+
+  buildInputs = [ gettext ];
+
+  meta = with lib; {
+    description = "Andrew's Web Libraries";
+    license = licenses.gpl2Plus;
+    homepage = "https://gitlab.com/davical-project/awl";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ henson ];
+  };
+
+}
diff --git a/pkgs/servers/web-apps/davical/default.nix b/pkgs/servers/web-apps/davical/default.nix
new file mode 100644
index 000000000000..caf088b71c0e
--- /dev/null
+++ b/pkgs/servers/web-apps/davical/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, lib, gettext, fetchFromGitLab }:
+
+let
+  awl = import ./awl.nix { inherit stdenv lib gettext fetchFromGitLab; };
+in
+stdenv.mkDerivation rec {
+  version = "1.1.10";
+  pname = "davical";
+
+  inherit awl;
+
+  src = fetchFromGitLab {
+    owner = "davical-project";
+    repo = "davical";
+    rev = "r${version}";
+    sha256 = "1mq9vs5mwa65shp8dxnpvgkdvlmwi2bglzfsgqqsdpxfnrjs024g";
+  };
+
+  # we patch so that the AWL utilities are found at the Nix location
+  postPatch = ''
+    sed "s|^awldirs=.*awl$|awldirs=\"${awl}/share/awl|g" -i dba/create-database.sh
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/davical
+    cp -r * $out/share/davical
+
+    runHook postInstall
+  '';
+
+  buildInputs = [ gettext ];
+
+  meta = with lib; {
+    description = "A robust CalDAV and CardDAV server";
+    license = licenses.gpl2Plus;
+    homepage = "https://www.davical.org";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ henson ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5169f977a56c..7eb3f6810981 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2246,6 +2246,8 @@ in
 
   datovka = libsForQt5.callPackage ../applications/networking/datovka { };
 
+  davical = callPackage ../servers/web-apps/davical { };
+
   dconf = callPackage ../development/libraries/dconf { };
 
   dcw-gmt = callPackage ../applications/gis/gmt/dcw.nix { };

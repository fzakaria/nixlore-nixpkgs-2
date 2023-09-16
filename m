From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gettext-pseudolocale: init at 0-unstable-2023-03-15
Date: Sat, 16 Sep 2023 14:35:48 +0000
Message-ID: <255490.patch.ccd17a840509@nixpkgs.nixlore.dev>
In-Reply-To: <255490@nixpkgs.nixlore.dev>
References: <255490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255490/commits/ccd17a840509947af67394531ed068181814967a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gettext-pseudolocale/default.nix          | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/libraries/gettext-pseudolocale/default.nix

diff --git a/pkgs/development/libraries/gettext-pseudolocale/default.nix b/pkgs/development/libraries/gettext-pseudolocale/default.nix
new file mode 100644
index 000000000000..0865359f61fc
--- /dev/null
+++ b/pkgs/development/libraries/gettext-pseudolocale/default.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, glib
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gettext-pseudolocale";
+  version = "0-unstable-2023-03-15";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "hadess";
+    repo = "gettext-pseudolocale";
+    rev = "2dc0491ea2ac016b8e8b746782595e56ae0c071b";
+    hash = "sha256-+uL8VjNjWCpt9i3SQ0FuMe160sAtSUQHT2IRxSIq0z4=";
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
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = with lib; {
+    description = "LD_PRELOAD library that hooks into gettext to highlight i18n bugs";
+    homepage = "https://gitlab.freedesktop.org/hadess/gettext-pseudolocale";
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b04a5fe03243..a29bb9cab1a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21614,6 +21614,8 @@ with pkgs;
 
   gettext = callPackage ../development/libraries/gettext { };
 
+  gettext-pseudolocale = callPackage ../development/libraries/gettext-pseudolocale { };
+
   gf2x = callPackage ../development/libraries/gf2x { };
 
   gd = callPackage ../development/libraries/gd {

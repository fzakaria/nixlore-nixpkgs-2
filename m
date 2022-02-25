From: "Luis Chavarriaga" <luischa123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] automathemely: init at 2022-02-24
Date: Fri, 25 Feb 2022 04:59:33 +0000
Message-ID: <161779.patch.2effff1c9c62@nixpkgs.nixlore.dev>
In-Reply-To: <161779@nixpkgs.nixlore.dev>
References: <161779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161779/commits/2effff1c9c6251401816d3c72d191a03e29c0810
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/automathemely/default.nix            | 84 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/applications/misc/automathemely/default.nix

diff --git a/pkgs/applications/misc/automathemely/default.nix b/pkgs/applications/misc/automathemely/default.nix
new file mode 100644
index 000000000000..8c4d344df4cb
--- /dev/null
+++ b/pkgs/applications/misc/automathemely/default.nix
@@ -0,0 +1,84 @@
+{ lib, fetchFromGitHub, fetchpatch, python3, libnotify, gobject-introspection, wrapGAppsHook, gtk3, stdenv }:
+
+# need to override this as astral 2.0 has breaking changes
+let
+  python3_ = python3.override {
+    packageOverrides = self: super: {
+      astral = super.astral.overrideAttrs (old: rec {
+        version = "1.10.1";
+        src = super.fetchPypi {
+          inherit version;
+          pname = "astral";
+          sha256 = "sha256-0qZyQ8RQMTHIVsr7GxJ23lKobluKHVB7fgi+5Ry2e/E=";
+        };
+      });
+    };
+  };
+
+in python3_.pkgs.buildPythonApplication rec {
+  pname = "automathemely";
+  version = "2022-02-24";
+
+  src = fetchFromGitHub {
+    owner = "C2N14";
+    repo = "AutomaThemely";
+    rev = "3f6f9973eb78c707454b53a26dbe746f8667a924";
+    sha256 = "sha256-90EKU1ycu+AY+ZVRPIC9sKn1w292r6wFMWp+qHC6czE=";
+  };
+
+  patches = [
+    # fixes restrictive permissions caused by copying files from the nix store
+    (fetchpatch {
+      name = "fix-copying-from-nix-store.patch";
+      url = "https://github.com/LuisChDev/AutomaThemely/commit/b9c26ad7e476809b9e8038c8cdafa1637380f11d.patch";
+      sha256 = "sha256-qmLKvog65TWdRfQTjSVJaS82kMqJdAv1QeGacwpbOEM=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+    gobject-introspection
+  ];
+
+  propagatedBuildInputs = with python3_.pkgs; [
+    astral
+    requests
+    pytz
+    tzlocal
+    schedule
+    pygobject3 # implicit dependency
+    gobject-introspection
+
+    libnotify
+    gtk3
+  ];
+
+  strictDeps = false;
+
+  postPatch = ''
+    find -name "*.py" -print0 | while IFS= read -r -d ''' file; do
+      patchShebangs "$file"
+    done
+
+    substituteInPlace automathemely/lib/installation_files/autostart.desktop \
+    --replace '/usr/bin/env python3' '${python3}/bin/python3'
+
+    substituteInPlace automathemely/lib/installation_files/sun-times.service \
+    --replace '/usr/bin/env python3' '${python3}/bin/python3'
+
+    substituteInPlace automathemely/lib/installation_files/sun-times.service \
+    --replace '/bin/bash' '${stdenv.shell}'
+
+    # tries to call itself during install just to read the version. And this causes  an attempt to read $HOME
+    substituteInPlace setup.py --replace 'from automathemely import __version__ as version' ' '
+    substituteInPlace setup.py --replace 'version=version' 'version="${version}"'
+  '';
+
+  doCheck = false; # no tests anyway, and again tries to access $HOME
+
+  meta = with lib; {
+    description =
+      "Simple, set-and-forget python application for changing between desktop themes according to light and dark hours";
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1656f6339188..383ff279f17a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -196,6 +196,8 @@ with pkgs;
 
   atkinson-hyperlegible = callPackage ../data/fonts/atkinson-hyperlegible { };
 
+  automathemely = callPackage ../applications/misc/automathemely { };
+
   atuin = callPackage ../tools/misc/atuin {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };

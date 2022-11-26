From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.porto: init at 0.0.2
Date: Sat, 26 Nov 2022 08:06:03 +0000
Message-ID: <202996.patch.cd1dcb710a65@nixpkgs.nixlore.dev>
In-Reply-To: <202996@nixpkgs.nixlore.dev>
References: <202996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202996/commits/cd1dcb710a65a84c2b786069507e28c83da60bec
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/porto/default.nix          | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/porto/default.nix

diff --git a/pkgs/development/python-modules/porto/default.nix b/pkgs/development/python-modules/porto/default.nix
new file mode 100644
index 000000000000..d40947541ea2
--- /dev/null
+++ b/pkgs/development/python-modules/porto/default.nix
@@ -0,0 +1,82 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, pypandoc
+, markdown
+, bleach
+, nbformat
+, jupyter-client
+, pygobject3
+, ipykernel
+, gtk3
+, webkitgtk
+, gtksourceview
+, gobject-introspection
+, wrapGAppsHook
+}:
+
+# Added as a python package instead of an application
+# because in this way it can be easily added to a python environment
+# like this: python3.withPackages (p: with p; [ numpy porto ])
+# and I think in general this is easier to compose
+
+buildPythonPackage rec {
+  pname = "porto";
+  version = "0.0.2";
+
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "cvfosammmm";
+    repo = "Porto";
+    rev = "v${version}";
+    hash = "sha256-akkPs8iz7RYdhiGau4Dsm1LzN/e/IJ+ZjyhKJrF44jM=";
+  };
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
+    webkitgtk
+    gtksourceview
+  ];
+
+  propagatedBuildInputs = [
+    pypandoc
+    markdown
+    bleach
+    nbformat
+    jupyter-client
+    pygobject3
+    ipykernel
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 resources/org.cvfosammmm.Porto.desktop -t $out/share/applications/
+    install -Dm444 resources/images/org.cvfosammmm.Porto.svg -t $out/share/icons/hicolor/scalable/apps/
+    install -Dm444 resources/org.cvfosammmm.Porto.appdata.xml -t $out/share/metainfo/
+    mkdir -p $out/share/porto/
+    cp -r app cell dialogs helpers resources result_factory notebook workspace $out/share/porto/
+    install -Dm555 __main__.py -T $out/bin/porto
+    runHook postInstall
+  '';
+
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      --prefix PYTHONPATH : $out/share/porto
+    )
+  '';
+
+  meta = with lib; {
+    description = "Run and edit Jupyter notebooks on the desktop, written in Python with Gtk";
+    homepage = "https://www.cvfosammmm.org/porto/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ chuangzhu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e37a723a121c..29caad8e3ec3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7254,6 +7254,8 @@ self: super: with self; {
 
   portend = callPackage ../development/python-modules/portend { };
 
+  porto = callPackage ../development/python-modules/porto { };
+
   portpicker = callPackage ../development/python-modules/portpicker { };
 
   posix_ipc = callPackage ../development/python-modules/posix_ipc { };

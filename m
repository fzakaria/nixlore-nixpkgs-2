From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-extensions-cli: init at 0.9.5
Date: Mon, 20 Mar 2023 21:53:41 +0000
Message-ID: <222254.patch.f8c705059f98@nixpkgs.nixlore.dev>
In-Reply-To: <222254@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254/commits/f8c705059f9820093d753157a7488a3c446f8d77
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/gnome-extensions-cli/default.nix     | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix

diff --git a/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
new file mode 100644
index 000000000000..78ff97b1ae1f
--- /dev/null
+++ b/pkgs/desktops/gnome/misc/gnome-extensions-cli/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, fetchPypi
+, buildPythonApplication
+, poetry-core
+, colorama
+, more-itertools
+, packaging
+, pydantic
+, requests
+, pygobject3
+, gobject-introspection
+, wrapGAppsNoGuiHook
+}:
+
+buildPythonApplication rec {
+  pname = "gnome-extensions-cli";
+  version = "0.9.5";
+  format = "pyproject";
+
+  src = fetchPypi {
+    pname = "gnome_extensions_cli";
+    inherit version;
+    hash = "sha256-4eRVmG5lqK8ql9WpvXsf18znOt7kDSnpQnLfy73doy4=";
+  };
+
+  nativeBuildInputs = [
+    gobject-introspection
+    poetry-core
+    wrapGAppsNoGuiHook
+  ];
+
+  propagatedBuildInputs = [
+    colorama
+    more-itertools
+    packaging
+    pydantic
+    requests
+    pygobject3
+  ];
+
+  pythonImportsCheck = [
+    "gnome_extensions_cli"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/essembeh/gnome-extensions-cli";
+    description = "Command line tool to manage your GNOME Shell extensions";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dylanmtaylor ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4057e0ca1dd7..73e215b790cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36736,6 +36736,8 @@ with pkgs;
 
   gnome-connections = callPackage ../desktops/gnome/apps/gnome-connections { };
 
+  gnome-extensions-cli = python3Packages.callPackage ../desktops/gnome/misc/gnome-extensions-cli { };
+
   gnome-text-editor = callPackage ../desktops/gnome/apps/gnome-text-editor { };
 
   gnome-tour = callPackage ../desktops/gnome/core/gnome-tour { };

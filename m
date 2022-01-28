From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] razerCommander: init at 1.2.1.2
Date: Fri, 28 Jan 2022 11:47:18 +0000
Message-ID: <157132.patch.7fa44b1cf5ef@nixpkgs.nixlore.dev>
In-Reply-To: <157132@nixpkgs.nixlore.dev>
References: <157132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157132/commits/7fa44b1cf5eff8bc56c4e610ad245a71ed66c850
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/razercommander/default.nix          | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/os-specific/linux/razercommander/default.nix

diff --git a/pkgs/os-specific/linux/razercommander/default.nix b/pkgs/os-specific/linux/razercommander/default.nix
new file mode 100644
index 000000000000..ff41f835ddea
--- /dev/null
+++ b/pkgs/os-specific/linux/razercommander/default.nix
@@ -0,0 +1,62 @@
+{ lib
+, meson
+, ninja
+, pkg-config
+, fetchFromGitLab
+, python3
+, wrapGAppsHook
+, gtk3
+, glib
+, desktop-file-utils
+, gobject-introspection
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "razerCommander";
+  version = "1.2.1.2";
+
+  format = "other";
+
+  src = fetchFromGitLab {
+    owner = "gabmus";
+    repo = "razerCommander";
+    rev = version;
+    sha256 = "NiLKui1GfEqb5MfsWZ9SYuwLQLCf67sn8tMKy9yk3mw=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    glib # for glib-compile-schemas
+    pkg-config
+    wrapGAppsHook
+    desktop-file-utils
+    gobject-introspection.setupHook
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+  ];
+
+  pythonPath = with python3.pkgs; [
+    pygobject3
+    openrazer
+  ];
+
+  # Work around setup hook issues https://github.com/NixOS/nixpkgs/issues/56943
+  strictDeps = false;
+
+  postPatch = ''
+    substituteInPlace razercommander/__main__.py \
+      --replace plugdev openrazer
+  '';
+
+  meta = with lib; {
+    description = "GTK contol center for managing razer peripherals on Linux";
+    homepage = "https://gitlab.com/gabmus/razerCommander";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55669acf3ede..6fecca6bcabd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27625,6 +27625,8 @@ with pkgs;
 
   qemacs = callPackage ../applications/editors/qemacs { };
 
+  razerCommander = callPackage ../os-specific/linux/razercommander { };
+
   rqbit = callPackage ../applications/networking/p2p/rqbit {
     inherit (darwin.apple_sdk.frameworks) Security;
   };

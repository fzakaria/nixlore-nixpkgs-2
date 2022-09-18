From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-info-collect: init at 0.1-7
Date: Sun, 18 Sep 2022 14:16:47 +0000
Message-ID: <191803.patch.7de978027d54@nixpkgs.nixlore.dev>
In-Reply-To: <191803@nixpkgs.nixlore.dev>
References: <191803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191803/commits/7de978027d5499d3db4843486ea8e9df43304c9e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blogs.gnome.org/aday/2022/08/25/help-improve-gnome/
---
 .../gnome/misc/gnome-info-collect/default.nix | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/desktops/gnome/misc/gnome-info-collect/default.nix

diff --git a/pkgs/desktops/gnome/misc/gnome-info-collect/default.nix b/pkgs/desktops/gnome/misc/gnome-info-collect/default.nix
new file mode 100644
index 000000000000..bd35383d2151
--- /dev/null
+++ b/pkgs/desktops/gnome/misc/gnome-info-collect/default.nix
@@ -0,0 +1,61 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, python3
+, meson
+, ninja
+, accountsservice
+, gnome
+, gnome-online-accounts
+, malcontent
+, gobject-introspection
+, wrapGAppsNoGuiHook
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "gnome-info-collect";
+  version = "1.0-7";
+
+  format = "other";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "vstanek";
+    repo = "gnome-info-collect";
+    rev = "v${version}";
+    sha256 = "sha256-9C1pVCOaGLz0xEd2eKuOQRu49GOLD7LnDYvgxpCgtF4=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gobject-introspection
+    wrapGAppsNoGuiHook
+  ];
+
+  buildInputs = [
+    accountsservice
+    gnome.gnome-remote-desktop
+    gnome.gnome-settings-daemon
+    gnome.gnome-shell
+    gnome.mutter
+    gnome-online-accounts
+    malcontent
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pygobject3
+    requests
+  ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/vstanek/gnome-info-collect";
+    description = "Simple utility to collect system information for improving GNOME";
+    maintainers = teams.gnome.members;
+    license = with licenses; [
+      lgpl21Only # Cambalache
+      gpl2Only # tools
+    ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfafedc083a3..3290b409935e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7001,6 +7001,8 @@ with pkgs;
 
   gnome-frog = callPackage ../applications/misc/gnome-frog { };
 
+  gnome-info-collect = callPackage ../desktops/gnome/misc/gnome-info-collect { };
+
   gnome-keysign = callPackage ../tools/security/gnome-keysign { };
 
   gnome-secrets = callPackage ../applications/misc/gnome-secrets { };

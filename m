From: "sund3RRR" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daikhan: init at 0.1.0
Date: Wed, 27 Sep 2023 14:53:40 +0000
Message-ID: <257656.patch.0f8d62db4e5e@nixpkgs.nixlore.dev>
In-Reply-To: <257656@nixpkgs.nixlore.dev>
References: <257656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257656/commits/0f8d62db4e5e3768175112dca1a613dc194b04aa
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/daikhan/default.nix | 63 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/applications/video/daikhan/default.nix

diff --git a/pkgs/applications/video/daikhan/default.nix b/pkgs/applications/video/daikhan/default.nix
new file mode 100644
index 000000000000..e1facdb910db
--- /dev/null
+++ b/pkgs/applications/video/daikhan/default.nix
@@ -0,0 +1,63 @@
+{ pkgs
+, lib
+, stdenv
+, callPackage
+, fetchFromGitLab
+, vala
+, meson
+, ninja
+, pkg-config
+, wrapGAppsHook4
+, gtk4
+, libadwaita
+, gst_all_1
+, xxHash
+, desktop-file-utils
+, appstream
+, appstream-glib
+, blueprint-compiler
+}:
+
+stdenv.mkDerivation rec {
+  pname = "daikhan";
+  version = "0.1.0";
+
+  src = fetchFromGitLab {
+    owner = "daikhan";
+    repo = "daikhan";
+    rev = "47522bf4f91a5c0d1770381c2b94023aef078a85";
+    hash = "sha256-IPRIJsvPMwA/YYiVwBPk73IE1Z/9hLgh20lIvp4DJVo=";
+  };
+
+  nativeBuildInputs = [
+    vala
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    appstream
+    desktop-file-utils
+    appstream-glib
+    blueprint-compiler
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    xxHash
+  ] ++ (with gst_all_1; [ 
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
+      gst-plugins-ugly
+      gstreamer
+      gst-plugins-rs
+    ]);
+
+  meta = with lib; {
+    description = "A media player for the modern desktop";
+    homepage = "https://gitlab.com/daikhan/daikhan";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ sund3RRR ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38b4dd9d0077..b14d1dad0cc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4954,6 +4954,8 @@ with pkgs;
 
   dagger = callPackage ../development/tools/continuous-integration/dagger { };
 
+  daikhan = callPackage ../applications/video/daikhan { };
+
   dale = callPackage ../development/compilers/dale { };
 
   damon = callPackage ../tools/admin/damon { };

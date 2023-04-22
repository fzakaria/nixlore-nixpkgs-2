From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flowtime: init at 3.0
Date: Sat, 22 Apr 2023 06:41:58 +0000
Message-ID: <227553.patch.ee81a6dc7d4b@nixpkgs.nixlore.dev>
In-Reply-To: <227553@nixpkgs.nixlore.dev>
References: <227553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227553/commits/ee81a6dc7d4bfde4f4d012fbebfe3ec04be9cf4d
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/flowtime/default.nix | 56 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/applications/misc/flowtime/default.nix

diff --git a/pkgs/applications/misc/flowtime/default.nix b/pkgs/applications/misc/flowtime/default.nix
new file mode 100644
index 000000000000..e08e12032700
--- /dev/null
+++ b/pkgs/applications/misc/flowtime/default.nix
@@ -0,0 +1,56 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, vala
+, meson
+, ninja
+, wrapGAppsHook4
+, libadwaita
+, libxml2
+, libgee
+, gst_all_1
+, gobject-introspection
+, desktop-file-utils
+, glib
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "flowtime";
+  version = "3.0";
+
+  src = fetchFromGitHub {
+    owner = "Diego-Ivan";
+    repo = "Flowtime";
+    rev = "v${version}";
+    hash = "sha256-op643yU7KdkTO9hT0iYTIqBP4oPe0MT1R5I3FAtN0/I=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    glib
+    gobject-introspection
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    libxml2
+    libgee
+  ] ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+  ]);
+
+  meta = with lib; {
+    description = "Get what motivates you done, without losing concentration";
+    homepage = "https://github.com/Diego-Ivan/Flowtime";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ foo-dogsquared ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68a68431ac68..3a4d4cdae66d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29880,6 +29880,8 @@ with pkgs;
 
   expenses = callPackage ../applications/misc/expenses { };
 
+  flowtime = callPackage ../applications/misc/flowtime { };
+
   fnott = callPackage ../applications/misc/fnott { };
 
   furnace = callPackage ../applications/audio/furnace {

From: "grindhold" <grindhold@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livechart: init at 1.9.1
Date: Tue, 10 May 2022 12:38:13 +0000
Message-ID: <172332.patch.e23a6eba2232@nixpkgs.nixlore.dev>
In-Reply-To: <172332@nixpkgs.nixlore.dev>
References: <172332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172332/commits/e23a6eba223227c05abddc66e1fd4eb0f9b85692
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/livechart/default.nix           | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/libraries/livechart/default.nix

diff --git a/pkgs/development/libraries/livechart/default.nix b/pkgs/development/libraries/livechart/default.nix
new file mode 100644
index 000000000000..42134eefef0a
--- /dev/null
+++ b/pkgs/development/libraries/livechart/default.nix
@@ -0,0 +1,34 @@
+{lib, stdenv, fetchFromGitHub, vala, meson, ninja, pkg-config, gtk3, glib, libgee}:
+
+stdenv.mkDerivation rec {
+  pname = "livechart";
+  version = "1.9.1";
+
+  src = fetchFromGitHub {
+    owner = "lcallarec";
+    repo = "live-chart";
+    rev = version;
+    hash = "sha256:0kiiih7ynjzppbks3zl3m3xj9gnl3slyf6n0ixyfr0j8nvgrwxgc";
+  };
+
+  nativeBuildInputs = [
+    vala
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    libgee
+  ];
+
+  meta = with lib; {
+    description = "Graph plotting widget for GTK 3";
+    homepage = "https://github.com/lcallarec/live-chart";
+    maintainers = with maintainers; [ grindhold ];
+    license = licenses.mit;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 786dcac3eea8..d3c0396cfd70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -759,6 +759,8 @@ with pkgs;
 
   libredirect = callPackage ../build-support/libredirect { };
 
+  livechart = callPackage ../development/libraries/livechart { };
+
   madonctl = callPackage ../applications/misc/madonctl { };
 
   copyDesktopItems = makeSetupHook { } ../build-support/setup-hooks/copy-desktop-items.sh;

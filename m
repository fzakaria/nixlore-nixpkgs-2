From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giara: init at 0.2
Date: Wed, 30 Sep 2020 17:39:28 +0000
Message-ID: <99188.patch.7a9c42d68656@nixpkgs.nixlore.dev>
In-Reply-To: <99188@nixpkgs.nixlore.dev>
References: <99188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99188/commits/7a9c42d6865648a29fde5a599fb89a0ba0a76b12
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/giara/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/networking/giara/default.nix

diff --git a/pkgs/applications/networking/giara/default.nix b/pkgs/applications/networking/giara/default.nix
new file mode 100644
index 000000000000..7ed199a3e389
--- /dev/null
+++ b/pkgs/applications/networking/giara/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchFromGitLab, lib, pkgs }:
+
+let
+  pname = "giara";
+  version = "0.2";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "World";
+    repo = pname;
+    rev = version;
+    sha256 = "1ca7ldf0rd19aixbdjvamqs55f3iig9wahgczik24r6knxj1bxl4";
+  };
+in
+
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = with pkgs; [
+    meson gobject-introspection pkg-config ninja python3 python3Packages.wrapPython wrapGAppsHook
+  ];
+
+  buildInputs = with pkgs; [
+    gtk3 webkitgtk gtksourceview4 libhandy glib-networking
+  ];
+
+  pythonPath = with pkgs.python3Packages; [
+    pygobject3 dateutil praw pillow mistune beautifulsoup4
+  ];
+
+  postInstall = ''
+    wrapPythonPrograms
+  '';
+
+  meta = with lib; {
+    description = "A Reddit app, built with Python, GTK and Handy. Created with mobile Linux in mind.";
+    maintainers = with maintainers; [ atemu ];
+    homepage = src.meta.homepage;
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85a07d01343a..d44f4eebf6ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21031,6 +21031,8 @@ in
 
   giada = callPackage ../applications/audio/giada {};
 
+  giara = callPackage ../applications/networking/giara/default.nix { };
+
   gitit = callPackage ../applications/misc/gitit {};
 
   gkrellm = callPackage ../applications/misc/gkrellm {

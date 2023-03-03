From: "Stephen Hassard" <steve@hassard.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdorfehs: init at 1.5
Date: Fri, 03 Mar 2023 22:01:28 +0000
Message-ID: <219417.patch.2161c4f6c40b@nixpkgs.nixlore.dev>
In-Reply-To: <219417@nixpkgs.nixlore.dev>
References: <219417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219417/commits/2161c4f6c40b33db2afc476e90c3ca82b053cd0d
X-GitHub-Login: shassard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../window-managers/sdorfehs/default.nix      | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/applications/window-managers/sdorfehs/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8cb1040d88b2..dd7671d00b65 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13544,6 +13544,12 @@
     githubId = 46294732;
     name = "Sharzy";
   };
+  shassard = {
+    email = "steve@hassard.net";
+    github = "shassard";
+    githubId = 2355041;
+    name = "Stephen Hassard";
+  };
   shawndellysse = {
     email = "sdellysse@gmail.com";
     github = "sdellysse";
diff --git a/pkgs/applications/window-managers/sdorfehs/default.nix b/pkgs/applications/window-managers/sdorfehs/default.nix
new file mode 100644
index 000000000000..7935e510ff9f
--- /dev/null
+++ b/pkgs/applications/window-managers/sdorfehs/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchgit
+, pkg-config
+, autoconf
+, makeWrapper
+, xorg
+, libX11
+, xorgproto
+, libXft
+, libXtst
+, libXi
+, libXres
+, libXrandr
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sdorfehs";
+  version = "1.5";
+
+  src = fetchgit {
+    name = "sdorfehs";
+    url = "https://github.com/jcs/${pname}";
+    rev = "v${version}";
+    sha256 = "sha256-FVEriT8WojUKrdBuxbr7rNIkFpfrkRtmuBw5Gscz2qM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoconf
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libX11
+    libXtst
+    libXi
+    libXres
+    libXft
+    libXrandr
+  ];
+
+  strictDeps = true;
+
+  installFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/jcs/sdorfehs";
+    description = "A tiling window manager descended from ratpoison";
+    license = licenses.gpl2Plus;
+
+    longDescription = ''
+      (pronounced "starfish")
+      sdorfehs is a tiling window manager descended from ratpoison (which itself is modeled after GNU Screen).
+      sdorfehs divides the screen into one or more frames, each only displaying one window at a time but can cycle through all available windows (those which are not being shown in another frame).
+      Like Screen, sdorfehs primarily uses prefixed/modal key bindings for most actions. sdorfehs's command mode is entered with a configurable keystroke (Control+a by default) which then allows a number of bindings accessible with just a single keystroke or any other combination. For example, to cycle through available windows in a frame, press Control+a then n.
+    '';
+
+    platforms = platforms.unix;
+    maintainers = [ maintainers.shassard ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4836d6377a26..7542188b05b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32055,6 +32055,8 @@ with pkgs;
 
   sc68 = callPackage ../applications/audio/sc68 { };
 
+  sdorfehs = callPackage ../applications/window-managers/sdorfehs { };
+
   sidplayfp = callPackage ../applications/audio/sidplayfp { };
 
   sndpeek = callPackage ../applications/audio/sndpeek { };

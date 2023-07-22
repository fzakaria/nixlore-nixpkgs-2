From: "Finn Krein" <finn@krein.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdg-terminal-exec: Init at 75fa03c9df3c96e16223f23b09f4d47e58a51233
Date: Sat, 22 Jul 2023 19:31:27 +0000
Message-ID: <244886.patch.45610b31483a@nixpkgs.nixlore.dev>
In-Reply-To: <244886@nixpkgs.nixlore.dev>
References: <244886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244886/commits/45610b31483a6eafcde5dfe3a9674fa39bddf1a0
X-GitHub-Login: sents
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in https://gitlab.gnome.org/GNOME/glib/-/issues/338 this is a temporary
solution to enable users to set their prefered terminal emulator in glib.
---
 .../xdg-terminal-exec/default.nix             | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix

diff --git a/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix b/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix
new file mode 100644
index 000000000000..9c88e7b6f42c
--- /dev/null
+++ b/pkgs/applications/terminal-emulators/xdg-terminal-exec/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, fetchFromGitHub, bash }:
+stdenv.mkDerivation rec {
+  pname = "xdg-terminal-exec";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Vladimir-csp";
+    repo = "xdg-terminal-exec";
+    rev = "75fa03c9df3c96e16223f23b09f4d47e58a51233";
+    hash = "sha256-6ESW54MH/iV9PB93J5d1QYbR1l4SSrHxs0uQdUFYuCg=";
+  };
+
+  preInstall = ''
+  substituteInPlace xdg-terminal-exec \
+    --replace "#!/bin/sh" "${bash}"
+  '';
+  installPhase = ''
+  mkdir -p $out/bin/
+  cp xdg-terminal-exec $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "Proposal for XDG terminal execution utility";
+    homepage = "https://github.com/Vladimir-csp/xdg-terminal-exec";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.sents ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfcb5541281e..c354c4ca14f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2924,6 +2924,8 @@ with pkgs;
 
   x3270 = callPackage ../applications/terminal-emulators/x3270 { };
 
+  xdg-terminal-exec = callPackage ../applications/terminal-emulators/xdg-terminal-exec { };
+
   xterm = callPackage ../applications/terminal-emulators/xterm { };
 
   xtermcontrol = callPackage ../applications/terminal-emulators/xtermcontrol { };

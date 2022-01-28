From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zutty: init at 0.11
Date: Fri, 28 Jan 2022 20:20:07 +0000
Message-ID: <157191.patch.79766760daae@nixpkgs.nixlore.dev>
In-Reply-To: <157191@nixpkgs.nixlore.dev>
References: <157191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157191/commits/79766760daae0f7aa99b0a1df856dda4d8202fcd
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/zutty/default.nix      | 63 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/applications/terminal-emulators/zutty/default.nix

diff --git a/pkgs/applications/terminal-emulators/zutty/default.nix b/pkgs/applications/terminal-emulators/zutty/default.nix
new file mode 100644
index 000000000000..f1a088ccd7af
--- /dev/null
+++ b/pkgs/applications/terminal-emulators/zutty/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, wafHook
+, python3
+, pkg-config
+, freetype
+, libglvnd
+, libXmu
+, fontmiscmisc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zutty";
+  version = "0.11";
+
+  src = fetchFromGitHub {
+    owner = "tomszilagyi";
+    repo = pname;
+    rev = version;
+    hash = "sha256-OUBGNLasFo1EmlpDE31CVu7u7B+cWcCB7ASqfU56i4k=";
+  };
+
+  nativeBuildInputs = [
+    wafHook
+    python3
+    pkg-config
+  ];
+
+  buildInputs = [
+    freetype
+    libglvnd
+    libXmu
+  ];
+
+  postPatch = ''
+    substituteInPlace src/options.h \
+      --replace '/usr/share/fonts' '${fontmiscmisc}/lib/X11/fonts/misc'
+  '';
+
+  postInstall = ''
+    install -Dm644 -t $out/share/doc/${pname} doc/*
+  '';
+
+  meta = with lib; {
+    homepage = "https://tomscii.sig7.se/zutty/";
+    description = "A high-end terminal for low-end systems";
+    longDescription = ''
+      Zutty is a terminal emulator for the X Window System, functionally
+      similar to several other X terminal emulators such as xterm, rxvt and
+      countless others. It is also similar to other, much more modern,
+      GPU-accelerated terminal emulators such as Alacritty and Kitty. What
+      really sets Zutty apart is its radically simple, yet extremely efficient
+      rendering implementation, coupled with a sufficiently complete feature
+      set to make it useful for a wide range of users. Zutty offers high
+      throughput with low latency, and strives to conform to relevant
+      (published or de-facto) standards.
+    '';
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ gravndal ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 740ac7b275d7..48fcb80e8814 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1213,6 +1213,8 @@ with pkgs;
 
   yaft = callPackage ../applications/terminal-emulators/yaft { };
 
+  zutty = callPackage ../applications/terminal-emulators/zutty { fontmiscmisc = xorg.fontmiscmisc; };
+
   aldo = callPackage ../applications/radio/aldo { };
 
   almanah = callPackage ../applications/misc/almanah { };

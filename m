From: "tartavull" <ignacio@tinymile.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hmm: init at v0.91
Date: Sun, 18 Sep 2022 18:04:46 +0000
Message-ID: <191826.patch.50a7eb67cff0@nixpkgs.nixlore.dev>
In-Reply-To: <191826@nixpkgs.nixlore.dev>
References: <191826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191826/commits/50a7eb67cff00aed8c40eb591ff87945b1511ae5
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

h-m-m (pronounced like the interjection "hmm") is a simple, fast,
keyboard-centric terminal-based tool for working with mind maps.
---
 maintainers/maintainer-list.nix           |  6 ++++
 pkgs/applications/editors/hmm/default.nix | 40 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/editors/hmm/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79dacff88b1c..30da39af61e6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13028,6 +13028,12 @@
     githubId = 506181;
     name = "Peter Marheine";
   };
+  tartavull = {
+    email = "tartavull@gmail.com";
+    github = "tartavull";
+    githubId = 4648166;
+    name = "Ignacio Tartavull";
+  };
   tasmo = {
     email = "tasmo@tasmo.de";
     github = "tasmo";
diff --git a/pkgs/applications/editors/hmm/default.nix b/pkgs/applications/editors/hmm/default.nix
new file mode 100644
index 000000000000..2e10133c83b0
--- /dev/null
+++ b/pkgs/applications/editors/hmm/default.nix
@@ -0,0 +1,40 @@
+{ stdenv
+, lib
+, makeWrapper
+, php
+, ncurses
+, coreutils
+, xclip
+}:
+
+stdenv.mkDerivation rec {
+  name = "h-m-m";
+
+  src = builtins.fetchGit {
+    url = "https://github.com/nadrad/h-m-m.git";
+    rev = "ecf74433844e5542f78f64f8a79807818743adff";
+  };
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r h-m-m $out/bin/h-m-m
+  '';
+  postFixup = ''
+    wrapProgram $out/bin/h-m-m \
+      --set PATH ${lib.makeBinPath [
+        php
+        ncurses
+        coreutils
+        xclip
+      ]}
+  '';
+
+  meta = with lib; {
+    description = "A simple, fast, keyboard-centric terminal-based tool for working with mind maps";
+    homepage = "https://github.com/nadrad/h-m-m";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ tartavull ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e35d9a37baba..aa4d7edd9436 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7507,6 +7507,8 @@ with pkgs;
 
   hivemind = callPackage ../applications/misc/hivemind { };
 
+  hmm = callPackage ../applications/editors/hmm { };
+
   hobbits = libsForQt5.callPackage ../tools/graphics/hobbits { };
 
   hfsprogs = callPackage ../tools/filesystems/hfsprogs { };

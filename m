From: "Anish Lakhwara" <anish@lakhwara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] init master
Date: Tue, 15 Sep 2020 09:09:22 +0000
Message-ID: <98038.patch.f85642cfad44@nixpkgs.nixlore.dev>
In-Reply-To: <98038@nixpkgs.nixlore.dev>
References: <98038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98038/commits/f85642cfad44d72ee5909e7eb063bf3128829c0e
X-GitHub-Login: Chickensoupwithrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/extensions/switcher/default.nix   | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/extensions/switcher/default.nix

diff --git a/pkgs/desktops/gnome-3/extensions/switcher/default.nix b/pkgs/desktops/gnome-3/extensions/switcher/default.nix
new file mode 100644
index 000000000000..5d60151468bb
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/switcher/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, glib, gnome3 }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-switcher";
+  version = "master";
+
+  src = fetchFromGitHub {
+    owner = "daniellandau";
+    repo = "switcher";
+    rev = "${version}";
+    sha256 = "0avzr1vza4fi29yy9dvs41vw98b39xzi1cp4yfrbl4g4gflkp2y4";
+  };
+
+  uuid = "switcher@landau.fi";
+
+  nativeBuildInputs = [
+    glib 
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/gnome-shell/extensions
+    cp -r ./ $out/share/gnome-shell/extensions/${uuid}
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description =
+      "GNOME Shell extension to switch windows or launch applications quickly by typing";
+    license = licenses.gpl3Plus;
+    #maintainers = with maintainers; [ chickensoupwithrice ];
+    homepage = "https://github.com/daniellandau/switcher";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91d9790fca8e..9747d25c207b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25493,6 +25493,7 @@ in
     draw-on-your-screen = callPackage ../desktops/gnome-3/extensions/draw-on-your-screen { };
     drop-down-terminal = callPackage ../desktops/gnome-3/extensions/drop-down-terminal { };
     emoji-selector = callPackage ../desktops/gnome-3/extensions/emoji-selector { };
+    switcher = callPackage ../desktops/gnome-3/extensions/switcher { };
     gsconnect = callPackage ../desktops/gnome-3/extensions/gsconnect { };
     icon-hider = callPackage ../desktops/gnome-3/extensions/icon-hider { };
     impatience = callPackage ../desktops/gnome-3/extensions/impatience { };

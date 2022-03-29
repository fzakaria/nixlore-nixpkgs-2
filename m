From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitesur-cursors: init at unstable-2022-06-17
Date: Tue, 29 Mar 2022 15:13:19 +0000
Message-ID: <166264.patch.3e5788b456e9@nixpkgs.nixlore.dev>
In-Reply-To: <166264@nixpkgs.nixlore.dev>
References: <166264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166264/commits/3e5788b456e9d3cd30e6d955344793c424ce4cc6
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/whitesur-cursors/default.nix | 23 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/data/icons/whitesur-cursors/default.nix

diff --git a/pkgs/data/icons/whitesur-cursors/default.nix b/pkgs/data/icons/whitesur-cursors/default.nix
new file mode 100644
index 000000000000..1d6b0ad723ce
--- /dev/null
+++ b/pkgs/data/icons/whitesur-cursors/default.nix
@@ -0,0 +1,23 @@
+{ fetchFromGitHub, lib }:
+
+fetchFromGitHub {
+  owner = "vinceliuice";
+  repo = "WhiteSur-cursors";
+  rev = "5c94e8c22de067282f4cf6d782afd7b75cdd08c8";
+  hash = "sha256-/eUH6EIWqzwUgHw1ZV8mws9Kip7W4t8RkInd0K22Nv4=";
+
+  extraPostFetch = ''
+    shopt -s extglob
+    mkdir -p $out/share/icons
+    cp -r $out/dist $out/share/icons/WhiteSur-cursors
+    rm -rf $out/!(share)
+  '';
+
+  meta = with lib; {
+    description = "WhiteSur cursors theme for linux desktops";
+    homepage = "https://github.com/vinceliuice/WhiteSur-cursors";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ sei40kr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f00ee1c353ff..32547b5f4a77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24544,6 +24544,8 @@ with pkgs;
 
   weather-icons = callPackage ../data/fonts/weather-icons { };
 
+  whitesur-cursors = callPackage ../data/icons/whitesur-cursors { };
+
   whitesur-gtk-theme = callPackage ../data/themes/whitesur {
     inherit (gnome) gnome-shell;
   };

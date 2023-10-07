From: "Hayden Curfman" <hcurfman@keemail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprsome: init at 0.1.11
Date: Sat, 07 Oct 2023 01:32:54 +0000
Message-ID: <259495.patch.d671df5d9a73@nixpkgs.nixlore.dev>
In-Reply-To: <259495@nixpkgs.nixlore.dev>
References: <259495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259495/commits/d671df5d9a730b10bde7da22c3d6aa1389e2f903
X-GitHub-Login: hcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprsome/default.nix               | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/window-managers/hyprwm/hyprsome/default.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprsome/default.nix b/pkgs/applications/window-managers/hyprwm/hyprsome/default.nix
new file mode 100644
index 000000000000..37b939489f21
--- /dev/null
+++ b/pkgs/applications/window-managers/hyprwm/hyprsome/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, rustPlatform
+, fetchCrate
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hyprsome";
+  version = "0.1.11";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-xNbBrLbyAbqb2PanlCD14TTkckHDwCFAX2iMQJWI/yk=";
+  };
+
+  cargoHash = "sha256-GDjul40Kpk7B6KKT55WxaoOL/2BZDv+5MeV6Agb0HJ4=";
+
+  meta = with lib; {
+    description = "Awesome-like workspaces for Hyprland";
+    homepage = "https://crates.io/crates/hyprsome";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ hhydraa ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d4b7832a14e..57484975274b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5710,6 +5710,8 @@ with pkgs;
 
   hyprshade = python311Packages.callPackage ../applications/window-managers/hyprwm/hyprshade { };
 
+  hyprsome = callPackage ../applications/window-managers/hyprwm/hyprsome { };
+
   hysteria = callPackage ../tools/networking/hysteria { };
 
   hyx = callPackage ../tools/text/hyx { };

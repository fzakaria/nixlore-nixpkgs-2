From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland-relative-workspace: init at 1.1.8-unstable-2023-04-25
Date: Tue, 04 Jul 2023 15:49:38 +0000
Message-ID: <241507.patch.c077586b2f05@nixpkgs.nixlore.dev>
In-Reply-To: <241507@nixpkgs.nixlore.dev>
References: <241507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241507/commits/c077586b2f054bbe198d6415a026383d4f0bccb1
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprland-relative-workspace/default.nix   | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/misc/hyprland-relative-workspace/default.nix

diff --git a/pkgs/applications/misc/hyprland-relative-workspace/default.nix b/pkgs/applications/misc/hyprland-relative-workspace/default.nix
new file mode 100644
index 000000000000..1a754186e399
--- /dev/null
+++ b/pkgs/applications/misc/hyprland-relative-workspace/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hyprland-relative-workspace";
+  version = "1.1.8-unstable-2023-04-25";
+
+  src = fetchFromGitHub {
+    owner = "CheesyPhoenix";
+    repo = pname;
+    rev = "708e9bf22f100a33948d7ab10bee390b2a454ff8";
+    sha256 = "sha256-PN3t3sVIFz1dKVtBEFLmPO9YAhXpbWcT5uurkNqtFqc=";
+  };
+
+  cargoSha256 = "sha256-Jh8eXkj7109z9Sdk97Dy0Hsh5ulSgTrQVRYBvKq/P+I=";
+
+  meta = with lib; {
+    description = "GNOME-like workspace switching in Hyprland";
+    homepage = "https://github.com/CheesyPhoenix/hyprland-relative-workspace";
+    license = licenses.mit;
+    maintainers = with maintainers; [ donovanglover ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9357c0743388..a4789437690e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5352,6 +5352,8 @@ with pkgs;
 
   hyprland-protocols = callPackage ../applications/window-managers/hyprwm/hyprland-protocols { };
 
+  hyprland-relative-workspace = callPackage ../applications/misc/hyprland-relative-workspace { };
+
   hyprland-share-picker = libsForQt5.callPackage ../applications/window-managers/hyprwm/xdg-desktop-portal-hyprland/hyprland-share-picker.nix { };
 
   hyprpaper = callPackage ../applications/window-managers/hyprwm/hyprpaper { };

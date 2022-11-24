From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] loupe: init at unstable-2023-03-01
Date: Thu, 24 Nov 2022 15:24:14 +0000
Message-ID: <202692.patch.89d246a5084b@nixpkgs.nixlore.dev>
In-Reply-To: <202692@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692/commits/89d246a5084bcde3faf4791f12bd8f181559a779
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/loupe/default.nix | 63 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/applications/graphics/loupe/default.nix

diff --git a/pkgs/applications/graphics/loupe/default.nix b/pkgs/applications/graphics/loupe/default.nix
new file mode 100644
index 000000000000..8cea8eef7ad4
--- /dev/null
+++ b/pkgs/applications/graphics/loupe/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, lib
+, fetchFromGitLab
+, rustPlatform
+, meson
+, pkg-config
+, gtk4
+, itstool
+, desktop-file-utils
+, ninja
+, wrapGAppsHook4
+, libadwaita
+, libgweather
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "loupe";
+  # latest maeson.build requires gtk4 >=4.9.4
+  # and gtk4-sys with feature v4_10 requires gtk4 >= 4.9
+  version = "unstable-2023-03-01";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "Incubator";
+    repo = "loupe";
+    rev = "01bebfef384610169d020ea31b083af7cc4eb1db";
+    hash = "sha256-FFsE5sXkmPti8hYwKjMo1xwgjep8CzxXZFm32JDYKZc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit (finalAttrs) src;
+    hash = "sha256-a9w6WmTEuuKY956RAhmiCo+ty/9dWjfI6JnXKCSa8JM=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    gtk4
+    itstool
+    desktop-file-utils # update-desktop-database
+    ninja
+    wrapGAppsHook4
+  ] ++ (with rustPlatform; [
+    cargoSetupHook
+    rust.cargo
+    rust.rustc
+  ]);
+
+  buildInputs = [
+    libadwaita
+    libgweather
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://gitlab.gnome.org/Incubator/loupe/";
+    description = "A simple image viewer application written with GTK4 and Rust";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ jk ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee5053358d9b..75251ba7b80b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5181,6 +5181,8 @@ with pkgs;
 
   lowdown = callPackage ../tools/typesetting/lowdown { };
 
+  loupe = callPackage ../applications/graphics/loupe { };
+
   numatop = callPackage ../os-specific/linux/numatop { };
 
   numworks-udev-rules = callPackage ../os-specific/linux/numworks-udev-rules { };

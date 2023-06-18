From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-clip-persist: init at 0.3.1
Date: Sun, 18 Jun 2023 14:15:31 +0000
Message-ID: <238426.patch.06af7f745f9a@nixpkgs.nixlore.dev>
In-Reply-To: <238426@nixpkgs.nixlore.dev>
References: <238426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238426/commits/06af7f745f9a9d0f91beff8c48eb82e179f10cd7
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/wayland/wl-clip-persist/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/wayland/wl-clip-persist/default.nix

diff --git a/pkgs/tools/wayland/wl-clip-persist/default.nix b/pkgs/tools/wayland/wl-clip-persist/default.nix
new file mode 100644
index 000000000000..0d5626ba1895
--- /dev/null
+++ b/pkgs/tools/wayland/wl-clip-persist/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, wayland
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "wl-clip-persist";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Linus789";
+    repo = "wl-clip-persist";
+    # upstream doesn't tag releases
+    rev = "6ba11a2aa295d780f0b2e8f005cf176601d153b0";
+    hash = "sha256-wg4xEXLAZpWflFejP7ob4cnmRvo9d/0dL9hceG+RUr0=";
+  };
+
+  cargoHash = "sha256-vNxNvJ5tA323EVArJ6glNslkq/Q6u7NsIpTYO1Q3GEw=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    wayland
+  ];
+
+  meta = with lib; {
+    inherit (wayland.meta) platforms;
+    homepage = "https://github.com/Linus789/wl-clip-persist";
+    description = "Keep Wayland clipboard even after programs close";
+    license = licenses.mit;
+    maintainers = with maintainers; [ thiagokokada ];
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index debd2a6ae5e6..e5d71ce9e111 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4452,6 +4452,8 @@ with pkgs;
 
   wdt = callPackage ../applications/networking/sync/wdt { };
 
+  wl-clip-persist = callPackage ../tools/wayland/wl-clip-persist { };
+
   wl-clipboard = callPackage ../tools/wayland/wl-clipboard { };
 
   wl-clipboard-x11 = callPackage ../tools/wayland/wl-clipboard-x11 { };

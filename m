From: "travisdavis-ops" <travisdavismedia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sov: init as v0.71
Date: Wed, 25 May 2022 12:07:07 +0000
Message-ID: <174492.patch.5cc50d2a26e3@nixpkgs.nixlore.dev>
In-Reply-To: <174492@nixpkgs.nixlore.dev>
References: <174492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174492/commits/5cc50d2a26e39694e76532bb14a6d0751e18e0c3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/sov/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/wayland/sov/default.nix

diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
new file mode 100644
index 000000000000..3cbdc4fc8144
--- /dev/null
+++ b/pkgs/tools/wayland/sov/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromGitHub
+, meson, pkg-config, wayland-scanner, ninja
+, wayland, wayland-protocols, freetype,
+...
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sov";
+  version = "0.71";
+
+  src = fetchFromGitHub {
+    owner = "milgra";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-6FdZ3UToeIAARxrOqSWBX+ALrlr4s2J0bj9c3l9ZTyQ=";
+  };
+
+  nativeBuildInputs = [ meson pkg-config wayland-scanner ninja ];
+  buildInputs = [ wayland wayland-protocols freetype];
+
+  meta = with lib; {
+    description = "An overlay that shows schemas for all workspaces to make navigation in sway easier.";
+    homepage = "https://github.com/milgra/sov";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ travisdavis-ops ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b30eeac305d6..1ff1114a933e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3058,6 +3058,8 @@ with pkgs;
 
   slurp = callPackage ../tools/wayland/slurp { };
 
+  sov = callPackage ../tools/wayland/sov { };
+
   swaykbdd = callPackage ../tools/wayland/swaykbdd { };
 
   swaycwd = callPackage ../tools/wayland/swaycwd { };

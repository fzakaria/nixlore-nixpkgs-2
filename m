From: "Tom" <twitchyliquid64@ciphersink.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sov: init at 0.63
Date: Tue, 26 Apr 2022 18:31:47 +0000
Message-ID: <170459.patch.491c958faf37@nixpkgs.nixlore.dev>
In-Reply-To: <170459@nixpkgs.nixlore.dev>
References: <170459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170459/commits/491c958faf375819e21dfd5b331a8e9c1ac08933
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/sov/default.nix | 59 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/tools/wayland/sov/default.nix

diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
new file mode 100644
index 000000000000..14dc1d02d432
--- /dev/null
+++ b/pkgs/tools/wayland/sov/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, meson
+, ninja
+, pkg-config
+, wayland
+, wayland-protocols
+, wayland-scanner
+, freetype
+, linuxHeaders
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sov";
+  version = "0.63";
+
+  src = fetchFromGitHub {
+    owner = "milgra";
+    repo = "sov";
+    rev = "${version}";
+    sha256 = "0qi0xhi47rmagcxzqcvfhbr3jp5ir24q3lahbdikv894yl85774i";
+  };
+
+  # Need <linux/limits.h> in addition to <limits.h>
+  patchPhase = ''
+    find . -type f -iname "*.c" -exec sed -i.bak '/limits.h/a #include <linux/limits.h>' "{}" +;
+  '';
+
+  outPath = [ "bin" "share" ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    cmake
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    linuxHeaders
+    freetype
+    wayland
+    wayland-protocols
+  ];
+
+  postInstall = ''
+    install -v -m0755 ../config $out/share/config
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/milgra/sov";
+    description = "An overlay that shows schemas for all workspaces to make navigation in sway easier.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ twitchyliquid64 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f432f8e4383..e30e8bbba685 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3052,6 +3052,8 @@ with pkgs;
 
   slurp = callPackage ../tools/wayland/slurp { };
 
+  sov = callPackage ../tools/wayland/sov { };
+
   swaykbdd = callPackage ../tools/wayland/swaykbdd { };
 
   swaycwd = callPackage ../tools/wayland/swaycwd { };

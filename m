From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] osk-sdl: init
Date: Tue, 02 Aug 2022 13:58:50 +0000
Message-ID: <184833.patch.a009cf5445bd@nixpkgs.nixlore.dev>
In-Reply-To: <184833@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833/commits/a009cf5445bd9454ee3cc3d0741c25fb03b18dd0
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/osk-sdl/default.nix | 51 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/misc/osk-sdl/default.nix

diff --git a/pkgs/tools/misc/osk-sdl/default.nix b/pkgs/tools/misc/osk-sdl/default.nix
new file mode 100644
index 000000000000..efb790c42d4e
--- /dev/null
+++ b/pkgs/tools/misc/osk-sdl/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, cryptsetup
+, dejavu_fonts
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, scdoc
+, SDL2
+, SDL2_ttf
+}:
+stdenv.mkDerivation rec {
+  pname = "osk-sdl";
+  version = "0.67.1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "postmarketOS";
+    repo = pname;
+    rev = version;
+    hash = "sha256-IgtSGxMKqzm8iIILnJ1ZEXSW0R4k6Ffm734XGH+P58w=";
+  };
+
+  postPatch = ''
+    substituteInPlace osk.conf \
+      --replace /usr/share/fonts/ttf-dejavu/DejaVuSans.ttf ${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+  ];
+
+  buildInputs = [
+    cryptsetup
+    dejavu_fonts
+    SDL2
+    SDL2_ttf
+  ];
+
+  meta = with lib; {
+    description = "SDL2 On-screen Keyboard";
+    homepage = "https://gitlab.com/postmarketOS/osk-sdl";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ tomfitzhenry ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04a672f2e5a8..e49e3d8f3a22 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21695,6 +21695,8 @@ with pkgs;
 
   orcania = callPackage ../development/libraries/orcania { };
 
+  osk-sdl = callPackage ../tools/misc/osk-sdl { };
+
   osm-gps-map = callPackage ../development/libraries/osm-gps-map { };
 
   osmid = callPackage ../applications/audio/osmid {};

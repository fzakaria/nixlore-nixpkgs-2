From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] SDL2_Pango: init at 2.1.5
Date: Tue, 08 Aug 2023 19:45:23 +0000
Message-ID: <248007.patch.ed1914d5df3d@nixpkgs.nixlore.dev>
In-Reply-To: <248007@nixpkgs.nixlore.dev>
References: <248007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248007/commits/ed1914d5df3d13b77461eae2690fbec5e3f69650
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/SDL2_Pango/default.nix          | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/SDL2_Pango/default.nix

diff --git a/pkgs/development/libraries/SDL2_Pango/default.nix b/pkgs/development/libraries/SDL2_Pango/default.nix
new file mode 100644
index 000000000000..e64c212e9409
--- /dev/null
+++ b/pkgs/development/libraries/SDL2_Pango/default.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, freetype, SDL2, autoreconfHook, pango, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "SDL_Pango";
+  version = "2.1.5";
+
+  src = fetchFromGitHub {
+    owner = "markuskimius";
+    repo = "SDL2_Pango";
+    rev = "v${version}";
+    hash = "sha256-8SL5ylxi87TuKreC8m2kxlLr8rcmwYYvwkp4vQZ9dkc=";
+  };
+
+  nativeBuildInputs = [ pkg-config autoreconfHook ];
+  buildInputs = [ SDL2 pango freetype ];
+
+  outputs = [ "out" "dev" ];
+
+  meta = with lib; {
+    description = "A library for graphically rendering internationalized and tagged text in SDL2 using TrueType fonts";
+    license = licenses.lgpl21;
+    platforms = platforms.all;
+    homepage = "https://github.com/markuskimius/SDL2_Pango";
+    maintainers = with maintainers; [ rardiol ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb0227923c81..45b71b103d71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24645,6 +24645,8 @@ with pkgs;
 
   SDL2_net = callPackage ../development/libraries/SDL2_net { };
 
+  SDL2_Pango = callPackage ../development/libraries/SDL2_Pango { };
+
   SDL2_gfx = callPackage ../development/libraries/SDL2_gfx { };
 
   SDL2_sound = callPackage ../development/libraries/SDL2_sound {

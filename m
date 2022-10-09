From: "victor" <victor@xirion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-cursors: init at 0.2.0
Date: Sun, 09 Oct 2022 11:24:26 +0000
Message-ID: <195221.patch.58a998cfd547@nixpkgs.nixlore.dev>
In-Reply-To: <195221@nixpkgs.nixlore.dev>
References: <195221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195221/commits/58a998cfd5472e0bfa340e998b2b49d28848eccb
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../data/icons/catppuccin-cursors/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/data/icons/catppuccin-cursors/default.nix

diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
new file mode 100644
index 000000000000..f7feb235c30a
--- /dev/null
+++ b/pkgs/data/icons/catppuccin-cursors/default.nix
@@ -0,0 +1,33 @@
+{ stdenvNoCC, lib, fetchFromGitHub, xcursorgen, inkscape, makeFontsConf }:
+
+stdenvNoCC.mkDerivation {
+  pname = "catppuccin-cursors";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "catppuccin";
+    repo = "cursors";
+    rev = "3d3023606939471c45cff7b643bffc5d5d4ff29c";
+    sha256 = "sha256-0wb84q1VtD1myIRxrfQMn9n6w1gFzMA1rHkPqXuXLP0=";
+  };
+
+  nativeBuildInputs = [ xcursorgen inkscape ];
+
+  FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+
+  buildPhase = ''
+    HOME="$NIX_BUILD_ROOT" PREFIX="/" DESTDIR=$out make build
+  '';
+
+  installPhase = ''
+    HOME="$NIX_BUILD_ROOT" PREFIX="/" DESTDIR=$out make install
+  '';
+
+  meta = with lib; {
+    description = "Soothing pastel mouse cursors";
+    homepage = "https://github.com/catppuccin/cursors";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ nullx76 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b51c0bbbe3d0..058a5cbdf0f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25685,6 +25685,8 @@ with pkgs;
 
   cascadia-code = callPackage ../data/fonts/cascadia-code { };
 
+  catppuccin-cursors = callPackage ../data/icons/catppuccin-cursors { };
+
   ccsymbols = callPackage ../data/fonts/ccsymbols { };
 
   charis-sil = callPackage ../data/fonts/charis-sil { };

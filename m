From: "btwiusegentoo" <66811008+btwiusegentoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apple-color-emoji: init at unstable-2020-04-13
Date: Wed, 29 Jul 2020 03:02:55 +0000
Message-ID: <94125.patch.4d4b0163de2f@nixpkgs.nixlore.dev>
In-Reply-To: <94125@nixpkgs.nixlore.dev>
References: <94125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94125/commits/4d4b0163de2f7e430d0f70cdb21e5929728492e6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/apple-color-emoji/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/data/fonts/apple-color-emoji/default.nix

diff --git a/pkgs/data/fonts/apple-color-emoji/default.nix b/pkgs/data/fonts/apple-color-emoji/default.nix
new file mode 100644
index 000000000000..d8e748cfb35e
--- /dev/null
+++ b/pkgs/data/fonts/apple-color-emoji/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, lib, fetchFromGitHub, python3, zopfli, pngquant, imagemagick, which }:
+
+let
+  python = python3.withPackages (
+    ps: with ps; [
+      fonttools
+      nototools
+    ]
+  );
+
+in
+stdenv.mkDerivation rec {
+  pname = "apple-color-emoji";
+  version = "unstable-2020-04-13";
+
+  src = fetchFromGitHub {
+    owner = "samuelngs";
+    repo = "apple-emoji-linux";
+    rev = "8c247a77eb0abe9fca1011a6ab75520dc761ff37";
+    sha256 = "1r0laf5g4gjrrv2xzr1l5bvkn7px9k02p6wknxaafm3mrmpxrk23";
+  };
+
+  dontConfigure = true;
+
+  nativeBuildInputs = [ python zopfli pngquant imagemagick which ];
+
+  enableParallelBuilding = true;
+
+  patchPhase = ''
+    substituteInPlace Makefile --replace 'HOME/.local/' 'out/'
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Color typeface used by iOS and macOS to display emoji";
+    homepage = "https://github.com/samuelngs/apple-emoji-linux";
+    license = with licenses; [ ofl asl20 ];
+    maintainers = with maintainers; [ btwiusegentoo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57b7f43be42f..18d301c7b157 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18439,6 +18439,8 @@ in
 
   ant-nebula-theme = callPackage ../data/themes/ant-theme/ant-nebula.nix { };
 
+  apple-color-emoji = callPackage ../data/fonts/apple-color-emoji { };
+
   arc-icon-theme = callPackage ../data/icons/arc-icon-theme { };
 
   arc-kde-theme = callPackage ../data/themes/arc-kde { };

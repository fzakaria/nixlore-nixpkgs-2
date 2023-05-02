From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tplay: init at 0.4.5
Date: Tue, 02 May 2023 19:32:59 +0000
Message-ID: <229526.patch.1a72bff2f340@nixpkgs.nixlore.dev>
In-Reply-To: <229526@nixpkgs.nixlore.dev>
References: <229526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229526/commits/1a72bff2f340662e4e76f0d119ebf6d2dad9e481
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tplay/default.nix | 51 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/misc/tplay/default.nix

diff --git a/pkgs/tools/misc/tplay/default.nix b/pkgs/tools/misc/tplay/default.nix
new file mode 100644
index 000000000000..f5c6592341e4
--- /dev/null
+++ b/pkgs/tools/misc/tplay/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, opencv
+, ffmpeg
+, llvmPackages_13
+, glibc
+}:
+
+let llvmPackages = llvmPackages_13; in
+rustPlatform.buildRustPackage rec {
+  pname = "tplay";
+  version = "0.4.5";
+
+  src = fetchFromGitHub {
+    # owner = "maxcurzi";
+    owner = "maxcurzi";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-qt5I5rel88NWJZ6dYLCp063PfVmGTzkUUKgF3JkhLQk=";
+  };
+
+  cargoHash = "sha256-7gG7V+QNp3YeRoLMSVO7bZL25jNr5EwT4FrvXoT2Gpo=";
+
+  configurePhase = ''
+    export LIBCLANG_PATH="${llvmPackages.libclang.lib}/lib";
+  '';
+
+  nativeBuildInputs = [
+    llvmPackages.clang
+    llvmPackages.libclang
+    llvmPackages.llvm
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    llvmPackages.libclang
+    glibc
+    opencv
+    ffmpeg
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/maxcurzi/tplay";
+    description = "A terminal ASCII media player. View images, gifs, videos, webcam, YouTube, etc.. directly in the terminal as ASCII art.";
+    license = licenses.mit;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 237846ef28c9..a455109a1cd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13975,6 +13975,8 @@ with pkgs;
 
   toybox = darwin.apple_sdk_11_0.callPackage ../tools/misc/toybox { };
 
+  tplay = callPackage ../tools/misc/tplay { };
+
   trackma = callPackage ../tools/misc/trackma { };
 
   trackma-curses = trackma.override { withCurses = true; };

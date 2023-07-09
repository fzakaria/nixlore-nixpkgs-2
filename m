From: "Rampoina" <rampoina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boswars: init at 2.8
Date: Sun, 09 Jul 2023 14:48:58 +0000
Message-ID: <242488.patch.68fef9edf548@nixpkgs.nixlore.dev>
In-Reply-To: <242488@nixpkgs.nixlore.dev>
References: <242488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242488/commits/68fef9edf548e85cf2deb2ddaced4869e6d085b5
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/boswars/default.nix  | 51 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/games/boswars/default.nix

diff --git a/pkgs/games/boswars/default.nix b/pkgs/games/boswars/default.nix
new file mode 100644
index 000000000000..9bb89acc8b20
--- /dev/null
+++ b/pkgs/games/boswars/default.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, makeWrapper, fetchpatch, fetchFromGitea, python3, zlib, strace
+, libGLU, SDL, pkg-config, lua5_1, libpng, libtheora, libvorbis }:
+
+stdenv.mkDerivation rec {
+  pname = "boswars";
+  version = "2.8";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = pname;
+    repo = pname;
+    rev = "${pname}-${version}";
+    hash = "sha256-UXPHDwuAoBK862slmQdWWXuu8odlpfGwe40HvUzm42c=";
+  };
+
+  nativeBuildInputs =
+    [ makeWrapper strace python3 pkg-config zlib libGLU SDL lua5_1 libpng ];
+
+  buildFlags = [ "STRATAGUS_LIB_PATH=$out/share/${pname}" ];
+
+  buildPhase = ''
+    python make.py release
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share
+
+    # data
+    install -d "$out"/share/${pname}/languages
+    python make.py install_data datadir=$out/share/${pname}
+
+    # binary
+    install -Dm755 fbuild/release/${pname} $out/bin/${pname}
+  '';
+
+  meta = {
+    description =
+      "A futuristic real-time strategy game featuring a dynamic rate-based economy.";
+    longDescription = ''
+      Bos Wars is a futuristic real-time strategy game featuring a dynamic rate-based economy. Resources are continuously produced while also being consumed by creating buildings and training new units. Bos Wars aims to create a completely original and fun open source RTS game.
+    '';
+    homepage = "www.boswars.com";
+    license = with lib.licenses; [
+      gpl2 # Code
+      gpl2Plus # Assets
+    ];
+    maintainers = with lib.maintainers; [ rampoina ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d17dadf9647..aa664a34da9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36623,6 +36623,8 @@ with pkgs;
 
   blockattack = callPackage ../games/blockattack { } ;
 
+  boswars = callPackage ../games/boswars { };
+
   colobot = callPackage ../games/colobot { };
 
   corsix-th = callPackage ../games/corsix-th { };

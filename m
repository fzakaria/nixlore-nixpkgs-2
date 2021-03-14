From: "Daniel Firth" <dan.firth@homotopic.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hashlink: init at 1.11
Date: Sun, 14 Mar 2021 14:52:03 +0000
Message-ID: <116321.patch.1051ee5493f4@nixpkgs.nixlore.dev>
In-Reply-To: <116321@nixpkgs.nixlore.dev>
References: <116321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116321/commits/1051ee5493f4e6d5825f72d40a2d3ade8e4db750
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/hashlink/default.nix            | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/compilers/hashlink/default.nix

diff --git a/pkgs/development/compilers/hashlink/default.nix b/pkgs/development/compilers/hashlink/default.nix
new file mode 100644
index 000000000000..c7d13a25854e
--- /dev/null
+++ b/pkgs/development/compilers/hashlink/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchFromGitHub, libpng, libjpeg_turbo, libvorbis, SDL2, mesa_glu, mbedtls, openal, libuv }:
+
+stdenv.mkDerivation rec {
+  pname = "hashlink";
+  version = "1.11";
+
+  src = fetchFromGitHub {
+    owner = "HaxeFoundation";
+    repo = "hashlink";
+    rev = version;
+    sha256 = "sha256-Mw0AMPK4fdaAdq+BjnFDpo0B9qhTrecD8roLA/JF/a0=";
+  };
+
+  buildInputs = [ libpng libjpeg_turbo libvorbis SDL2 mesa_glu mbedtls openal libuv ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/lib $out/include
+    cp hl $out/bin
+    cp libhl.so *.hdll $out/lib
+    cp src/hl.h src/hlc.h src/hlc_main.c $out/include
+  '';
+
+  meta = with lib; {
+    description = "A virtual machine for Haxe";
+    homepage = "https://hashlink.haxe.org";
+    license = licenses.mit;
+    maintainers = [ maintainers.locallycompact ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26f4e09cceab..fdf97f4cd03d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10295,6 +10295,8 @@ in
       graphviz = graphviz-nox;
     });
 
+  hashlink = callPackage ../development/compilers/hashlink { };
+
   inherit (callPackage ../development/compilers/haxe {
     ocamlPackages = ocaml-ng.ocamlPackages_4_05;
   }) haxe_3_2 haxe_3_4;

From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ps3iso-utils: init at 277db7de
Date: Tue, 26 Jul 2022 13:50:59 +0000
Message-ID: <182974.patch.9383b5d39c11@nixpkgs.nixlore.dev>
In-Reply-To: <182974@nixpkgs.nixlore.dev>
References: <182974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182974/commits/9383b5d39c11318572344b8014b938346464ba85
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/ps3iso-utils/default.nix | 56 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/tools/games/ps3iso-utils/default.nix

diff --git a/pkgs/tools/games/ps3iso-utils/default.nix b/pkgs/tools/games/ps3iso-utils/default.nix
new file mode 100644
index 000000000000..28ec4ac9bdd0
--- /dev/null
+++ b/pkgs/tools/games/ps3iso-utils/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, makeWrapper
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  name = "ps3iso-utils";
+  version = "277db7de";
+
+  src = fetchFromGitHub {
+    owner = "bucanero";
+    repo = "ps3iso-utils";
+    rev = version;
+    sha256 = "sha256-CVzJxbYJ2zbBGreqkRFNf3Nw2nj2vpK63DolCYzDFes=";
+  };
+
+  buildPhase = ''
+    pushd makeps3iso
+    make
+    ls
+    popd
+
+    pushd extractps3iso
+    make
+    popd
+
+    pushd patchps3iso
+    make
+    popd
+
+    pushd splitps3iso
+    make
+    popd
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m 0755 makeps3iso/makeps3iso $out/bin
+    install -m 0755 splitps3iso/splitps3iso $out/bin
+    install -m 0755 extractps3iso/extractps3iso $out/bin
+    install -m 0755 patchps3iso/patchps3iso $out/bin
+  '';
+
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  meta = {
+    homepage = "https://github.com/bucanero/ps3iso-utils";
+    description = "Windows, Linux, and macOS builds of Estwald's PS3ISO utilities";
+    license = lib.licenses.gpl3;
+    maintainers = [ "evanjs" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a6f3d57e6e0..488960f0ddc6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9885,6 +9885,8 @@ with pkgs;
 
   progress = callPackage ../tools/misc/progress { };
 
+  ps3iso-utils = callPackage ../tools/games/ps3iso-utils { };
+
   ps3netsrv = callPackage ../servers/ps3netsrv { };
 
   pscircle = callPackage ../os-specific/linux/pscircle { };

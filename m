From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minivmac: init at 36.04
Date: Fri, 21 Oct 2022 12:10:16 +0000
Message-ID: <197064.patch.f22af4f3bd60@nixpkgs.nixlore.dev>
In-Reply-To: <197064@nixpkgs.nixlore.dev>
References: <197064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197064/commits/f22af4f3bd605be21f07e42cf90498b58159e42b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/minivmac/default.nix            | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/emulators/minivmac/default.nix

diff --git a/pkgs/applications/emulators/minivmac/default.nix b/pkgs/applications/emulators/minivmac/default.nix
new file mode 100644
index 000000000000..8d190d55aee0
--- /dev/null
+++ b/pkgs/applications/emulators/minivmac/default.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchurl, libX11 }:
+
+let
+  inherit (stdenv.hostPlatform) system;
+
+  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  arch = {
+    "x86_64-linux" = "lx64";
+    "i686-linux" = "lx86";
+  }."${system}" or throwSystem;
+
+in
+stdenv.mkDerivation rec {
+  pname = "minivmac";
+  version = "36.04";
+
+  src = fetchurl {
+    url = "https://www.gryphel.com/d/minivmac/minivmac-36.04/minivmac-${version}.src.tgz";
+    sha256 = "sha256-m3NDzsh3Ixd6ID5prTuvIPSbTo8DYZ42bEvycFFn36Q=";
+  };
+
+  buildInputs = [ libX11 ];
+
+  buildPhase = ''
+    $CC setup/tool.c -o setup_t
+    ./setup_t -t ${arch} > setup.sh
+    . setup.sh
+    make
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 minivmac $out/bin/minivmac
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A miniature early Macintosh emulator";
+    homepage = "https://www.gryphel.com/c/minivmac/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ candyc1oud ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7ebca4b24c28..53a823238c9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8582,6 +8582,8 @@ with pkgs;
 
   ministat = callPackage ../tools/misc/ministat { };
 
+  minivmac = callPackage ../applications/emulators/minivmac { };
+
   mjolnir = callPackage ../servers/mjolnir { };
 
   mmutils = callPackage ../tools/X11/mmutils { };

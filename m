From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolframscript: init at 12.1.0
Date: Tue, 21 Jul 2020 07:41:42 +0000
Message-ID: <93579.patch.561a12e64f83@nixpkgs.nixlore.dev>
In-Reply-To: <93579@nixpkgs.nixlore.dev>
References: <93579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93579/commits/561a12e64f83c422dedbe4921424dcd655df89a0
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/wolframscript/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/science/math/wolframscript/default.nix

diff --git a/pkgs/applications/science/math/wolframscript/default.nix b/pkgs/applications/science/math/wolframscript/default.nix
new file mode 100644
index 000000000000..161711800df8
--- /dev/null
+++ b/pkgs/applications/science/math/wolframscript/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, requireFile, dpkg, glibc, gcc-unwrapped, autoPatchelfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "wolframscript";
+  version = "12.1.0";
+
+  src = requireFile rec {
+    name = "WolframScript_${version}_LINUX64_amd64.deb";
+    message = ''
+      This nix expression requires that ${name} is
+      already part of the store. Download file from wolfram website
+      https://account.wolfram.com/products/downloads/wolframscript
+      and add it to the nix store with nix-store --add-fixed sha256 <FILE>.
+    '';
+    sha256 = "397b67fd1879c6009d23b40c55a43ff104a7253abb87de221faeeb374765aca1";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook # Automatically setup the loader, and do the magic
+    dpkg
+  ];
+
+  buildInputs = [
+    glibc
+    gcc-unwrapped
+  ];
+
+  unpackPhase = "true";
+
+  installPhase = ''
+    mkdir -p $out $out/share/wolframscript
+
+    # install binaries
+    dpkg --fsys-tarfile $src | \
+      tar --strip-components=4 -xv -C $out ./opt/Wolfram/WolframScript
+
+    # install share folder
+    dpkg --fsys-tarfile $src | \
+      tar --strip-components=3 -xv -C $out/share/wolframscript ./usr/share
+  '';
+
+  meta = with stdenv.lib; {
+    description = "WolframScript enables Wolfram Language code to be run from any terminal";
+    homepage = https://www.wolfram.com/wolframscript/;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ offline ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c3a450031fa..d5b58d632822 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25193,6 +25193,8 @@ in
   mathematica10 = callPackage ../applications/science/math/mathematica/10.nix { };
   mathematica11 = callPackage ../applications/science/math/mathematica/11.nix { };
 
+  wolframscript = callPackage ../applications/science/math/wolframscript { };
+
   metis = callPackage ../development/libraries/science/math/metis {};
 
   nauty = callPackage ../applications/science/math/nauty {};

From: "Joshua Trees" <me@jtrees.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uxn: init at 2021-08-26-c6c31aa
Date: Thu, 26 Aug 2021 00:23:31 +0000
Message-ID: <135723.patch.c4fc5adeff2c@nixpkgs.nixlore.dev>
In-Reply-To: <135723@nixpkgs.nixlore.dev>
References: <135723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135723/commits/c4fc5adeff2c7c498452d839fc1362f22bb932d3
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uxn/default.nix       | 49 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/misc/uxn/default.nix

diff --git a/pkgs/misc/uxn/default.nix b/pkgs/misc/uxn/default.nix
new file mode 100644
index 000000000000..7a47d0dbcc0a
--- /dev/null
+++ b/pkgs/misc/uxn/default.nix
@@ -0,0 +1,49 @@
+{ pkgs ? import <nixpkgs> {} }:
+
+with pkgs;
+
+stdenv.mkDerivation rec {
+  pname = "uxn";
+  version = "2021-08-26-c6c31aa";
+
+  src = fetchFromSourcehut {
+    owner = "~rabbits";
+    repo = pname;
+    rev = "c6c31aa81546ac2348efd4031e3130ca22e9d9a0";
+    sha256 = "0r3qpx4cwbd9plp4y0yk14ys3impm31d47sa93d4n7vr4j7p7aim";
+  };
+
+  buildInputs = [ SDL2 ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    CFLAGS="-std=c89 -Wall -Wno-unknown-pragmas -DNDEBUG -Os -g0 -s"
+    UXNEMU_LDFLAGS="$(sdl2-config --cflags --libs)"
+
+    mkdir bin
+    cc $CFLAGS src/uxnasm.c -o bin/uxnasm
+    cc $CFLAGS src/uxn-fast.c src/devices/ppu.c src/devices/apu.c src/uxnemu.c $UXNEMU_LDFLAGS -o bin/uxnemu
+    cc $CFLAGS src/uxn-fast.c src/uxncli.c -o bin/uxncli
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+
+    cp ./bin/uxnemu "$out/bin/"
+    cp ./bin/uxnasm "$out/bin/"
+    cp ./bin/uxncli "$out/bin/"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "An assembler and emulator for the Uxn stack-machine";
+    homepage = "https://wiki.xxiivv.com/site/uxn.html";
+    licence = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85af183b8bcd..3512795188bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31141,6 +31141,8 @@ in
 
   unixcw = callPackage ../applications/radio/unixcw { };
 
+  uxn = callPackage ../misc/uxn { };
+
   vault = callPackage ../tools/security/vault { };
 
   vault-bin = callPackage ../tools/security/vault/vault-bin.nix { };

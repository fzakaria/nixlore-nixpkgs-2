From: "fedx-sudo" <fedx-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quickemu: init at 2.2.6
Date: Wed, 20 Oct 2021 14:54:55 +0000
Message-ID: <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
In-Reply-To: <142371@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371/commits/3efb07b9cca50661c84e9242d70ed2eb571da43c
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quickemu: init at 2.2.6

quickemu: init at 2.2.6

Added quickemu to nixpkgs

quickemu: init at 2.2.6

quickemu: init at 2.2.6

remove bad merge files

quickemu: init at 2.2.6

quickemu: init at 2.2.6

quickemu: init at 2.2.6

refactor default.nix for better readability/efficancy. quickemu: init at
2.2.6

refactor default.nix for better readability/efficancy. quickemu: init at
2.2.6

refactor default.nix for better readability/efficancy. quickemu: init at
2.2.6

refactor default.nix for better readability/efficancy. quickemu: init at
2.2.6

refactor default.nix for better readability/efficancy. quickemu: init at
2.2.6

refactor default.nix for better readability/efficancy. quickemu: init at
2.2.6

refactor default.nix for better readability/efficancy. quickemu: init at
2.2.6

refactor default.nix for better readability/efficancy. quickemu: init at
2.2.6

refactor default.nix for better readability/efficancy.

Update pkgs/development/quickemu/default.nix

Co-authored-by: Bruno Bigras <bigras.bruno@gmail.com>

Update pkgs/development/quickemu/default.nix

Co-authored-by: Michele Guerini Rocco <rnhmjoj@users.noreply.github.com>

quickemu: init at 2.2.6

quickemu: init at 2.2.6

Update pkgs/development/quickemu/default.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

Update pkgs/development/quickemu/default.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

Update pkgs/development/quickemu/default.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

Update pkgs/development/quickemu/default.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

Update pkgs/development/quickemu/default.nix

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>

quickemu: init at 2.2.6
---
 pkgs/development/quickemu/default.nix | 72 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/quickemu/default.nix

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
new file mode 100644
index 000000000000..fc3a09b4c7df
--- /dev/null
+++ b/pkgs/development/quickemu/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+, makeWrapper
+, qemu
+, gnugrep
+, lsb-release
+, jq
+, procps
+, python3
+, cdrtools
+, usbutils
+, util-linux
+, spicy
+, swtpm
+, wget
+, xdg-user-dirs
+, xrandr
+, zsync
+}:
+let
+  runtimePaths = [
+    qemu
+    gnugrep
+    jq
+    lsb-release
+    procps
+    python3
+    cdrtools
+    usbutils
+    util-linux
+    spicy
+    swtpm
+    wget
+    xdg-user-dirs
+    xrandr
+    zsync
+  ];
+in
+
+stdenv.mkDerivation rec {
+  pname = "quickemu";
+  version = "2.2.6";
+
+  src = fetchFromGitHub {
+    owner = "wimpysworld";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-gextBOWxJafwdWzkp89thhRgcy1XBTDh2VyseHQM1G0=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t "$out/bin" quickemu quickget macrecovery
+
+   for f in quickget macrecovery quickemu; do
+    wrapProgram $out/bin/$f --prefix PATH : "${lib.makeBinPath runtimePaths}"
+   done
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Quickly create and run optimised Windows, macOS and Linux desktop virtual machines";
+    homepage = "https://github.com/wimpysworld/quickemu";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fedx-sudo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f96308642168..ec15f29380d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -164,6 +164,8 @@ with pkgs;
 
   addOpenGLRunpath = callPackage ../build-support/add-opengl-runpath { };
 
+  quickemu = callPackage ../development/quickemu { };
+
   aether = callPackage ../applications/networking/aether { };
 
   alda = callPackage ../development/interpreters/alda { };

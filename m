From: "noisersup" <patryk@kwiatek.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blkhash: init at 0.7.1
Date: Thu, 09 Feb 2023 18:03:46 +0000
Message-ID: <215551.patch.7944544336d7@nixpkgs.nixlore.dev>
In-Reply-To: <215551@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551/commits/7944544336d754476e2b5b65ad1f60cee909a44d
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/blkhash/default.nix | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/libraries/blkhash/default.nix

diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
new file mode 100644
index 000000000000..c5ddc977c090
--- /dev/null
+++ b/pkgs/development/libraries/blkhash/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchFromGitLab
+, asciidoc
+, enableLibnbd ? stdenv.isLinux, libnbd
+, makeWrapper
+, meson
+, ninja
+, openssl
+, pkg-config
+, python3Packages
+, qemu-utils
+}:
+let
+  unity = fetchFromGitHub {
+    owner = "ThrowTheSwitch";
+    repo = "Unity";
+    rev = "f9879bf7d82108c3eefd5fc378983317898616f3";
+    sha256 = "sha256-AtW15e2ZBgOoqrA/5fM6GIjlIVLHVqwpBPCXo4UUZxc=";
+  };
+in
+stdenv.mkDerivation rec {
+  version = "0.7.1";
+  pname = "blkhash";
+
+  src = fetchFromGitLab {
+    owner = "nirs";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-U43X/kYAVRxlzFS4PSIvmZoAJEgkcmqq/nTTqavCYpI=";
+  };
+
+  postUnpack = ''(
+    cd "$sourceRoot/subprojects"
+    cp -R --no-preserve=mode,ownership ${unity} unity
+  )'';
+
+  buildInputs = [ ] ++ lib.optional (enableLibnbd) libnbd;
+
+  nativeBuildInputs = [
+    asciidoc
+    makeWrapper
+    meson
+    ninja
+    openssl
+    pkg-config
+  ];
+
+  # don't enforce libnbd
+  mesonAutoFeatures = "auto";
+
+  postInstall = ''
+    wrapProgram $out/bin/blksum --set PATH ${lib.makeBinPath [ qemu-utils ]}
+  '';
+
+  meta = with lib; {
+    description = "Block based hash optimized for disk images";
+    homepage = "https://gitlab.com/nirs/blkhash";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ noisersup ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9557e18f8a0..d9d1b8c986d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -324,6 +324,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
+  blkhash = callPackage ../development/libraries/blkhash { };
+
   bootstrap-studio = callPackage ../development/web/bootstrap-studio {};
 
   breakpad = callPackage ../development/misc/breakpad { };

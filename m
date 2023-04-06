From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiio: fix cross compilation
Date: Thu, 06 Apr 2023 02:06:36 +0000
Message-ID: <224926.patch.6685004cd5d8@nixpkgs.nixlore.dev>
In-Reply-To: <224926@nixpkgs.nixlore.dev>
References: <224926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224926/commits/6685004cd5d872185df2ccb758c15809f1ca05ef
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libiio/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
index 815f23a05278..d217fbd82384 100644
--- a/pkgs/development/libraries/libiio/default.nix
+++ b/pkgs/development/libraries/libiio/default.nix
@@ -37,19 +37,19 @@ stdenv.mkDerivation rec {
     flex
     bison
     pkg-config
-  ];
+    python
+  ] ++ lib.optional python.isPy3k python.pkgs.setuptools;
 
   buildInputs = [
-    python
     libxml2
     libusb1
-  ] ++ lib.optional python.isPy3k python.pkgs.setuptools
-    ++ lib.optional avahiSupport avahi
+  ] ++ lib.optional avahiSupport avahi
     ++ lib.optional stdenv.isLinux libaio
     ++ lib.optionals stdenv.isDarwin [ CFNetwork CoreServices ];
 
   cmakeFlags = [
     "-DUDEV_RULES_INSTALL_DIR=${placeholder "out"}/lib/udev/rules.d"
+    "-DPython_EXECUTABLE=${python.pythonForBuild.interpreter}"
     "-DPYTHON_BINDINGS=on"
     # osx framework is disabled,
     # the linux-like directory structure is used for proper output splitting

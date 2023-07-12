From: "Simone Ruffini" <simone.ruffini.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bootcommander: init at 1.17.00
Date: Wed, 12 Jul 2023 19:57:56 +0000
Message-ID: <243137.patch.5b038ce1937b@nixpkgs.nixlore.dev>
In-Reply-To: <243137@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137/commits/5b038ce1937b86ca50d7e97fa437ad141240467c
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/bo/bootcommander/package.nix

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>

Update pkgs/by-name/li/libopenblt/package.nix

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>

update Bootcommander package.nix

commit
---
 pkgs/by-name/bo/bootcommander/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/bo/bootcommander/package.nix

diff --git a/pkgs/by-name/bo/bootcommander/package.nix b/pkgs/by-name/bo/bootcommander/package.nix
new file mode 100644
index 000000000000..c92348801140
--- /dev/null
+++ b/pkgs/by-name/bo/bootcommander/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libopenblt,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bootcommander";
+  version = "1.15.00";
+
+  src = fetchFromGitHub {
+    owner = "feaser";
+    repo = "openblt";
+    rev = "refs/tags/openblt_v0${lib.replaceStrings [ "." ] [ "" ] finalAttrs.version}"; # will break at version 10.x.x
+    sparseCheckout = [ "Host/Source/" ];
+    hash = "sha256-eO72zVZFFQPoo75pfeqawwYKimoLqUeqnzz/E2YvSYc=";
+  };
+
+  preConfigure = ''
+    export SRCDIRPWD=$(pwd) # to avoid using NIX_BUILD_TOP
+    cd ./Host/Source/BootCommander/
+  '';
+
+  installPhase = ''
+    cd $SRCDIRPWD
+    runHook preInstall
+    install -D "Host/BootCommander" "$out/bin/BootCommander"
+    ln -s "$out/bin/BootCommander" "$out/bin/bootcommander"
+    runHook postInstall
+  '';
+
+  buildInputs = [ libopenblt ];
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "CLI program to perform firmware updates on microcontrollers that run the OpenBLT bootloader";
+    homepage = "https://www.feaser.com/openblt/doku.php?id=manual:bootcommander";
+    mainProgram = "BootCommander";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ simoneruffini ];
+  };
+})

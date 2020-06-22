From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Move shellcheck to checkPhase and disable check
Date: Mon, 22 Jun 2020 16:11:29 +0000
Message-ID: <91295.patch.0ed97a81168b@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295/commits/0ed97a81168b3c725f8a6555d2f005bd62709ca2
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seem to be issues with ghc on aarch64, so this makes it easy to
enable/disable the use of shellcheck, which is written in Haskell.
---
 .../system/boot/loader/raspberrypi/raspberrypi-builder.nix  | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix
index 2377a63ccbc5..ea5ba716dddf 100644
--- a/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix
+++ b/nixos/modules/system/boot/loader/raspberrypi/raspberrypi-builder.nix
@@ -3,8 +3,10 @@
 pkgs.substituteAll {
   src = ./raspberrypi-builder.sh;
   isExecutable = true;
-  postInstall = "shellcheck $out";
-  nativeBuildInputs = [ pkgs.buildPackages.shellcheck ];
+
+  checkPhase = "shellcheck $out";
+  checkInputs = [ pkgs.buildPackages.shellcheck ];
+  doCheck = false;
 
   inherit (pkgs.buildPackages) bash;
   path = with pkgs.buildPackages; [coreutils gnused gnugrep];

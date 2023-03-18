From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] vpnc: disable install parallelism
Date: Sat, 18 Mar 2023 06:55:13 +0000
Message-ID: <221784.patch.49000d52e01f@nixpkgs.nixlore.dev>
In-Reply-To: <221784@nixpkgs.nixlore.dev>
References: <221784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221784/commits/49000d52e01fd1caf6490f8148bd270c3563a4f9
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change parallel installs fail as:

    install flags: -j1
    ...
    install -m644 src/doc/*.md ...-vpnc-unstable-2021-11-04/share/doc/vpnc
    install: target '...-vpnc-unstable-2021-11-04/share/doc/vpnc': No such file or directory
---
 pkgs/tools/networking/vpnc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/networking/vpnc/default.nix b/pkgs/tools/networking/vpnc/default.nix
index 4fbb26eba21d..f9507cf459c7 100644
--- a/pkgs/tools/networking/vpnc/default.nix
+++ b/pkgs/tools/networking/vpnc/default.nix
@@ -32,6 +32,10 @@ stdenv.mkDerivation {
   '';
 
   enableParallelBuilding = true;
+  # Missing install depends:
+  #   install: target '...-vpnc-unstable-2021-11-04/share/doc/vpnc': No such file or directory
+  #   make: *** [Makefile:149: install-doc] Error 1
+  enableParallelInstalling = false;
 
   meta = with lib; {
     homepage = "https://davidepucci.it/doc/vpnc/";

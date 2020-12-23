From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pipewire: move gstreamer plugins to separate output
Date: Wed, 23 Dec 2020 20:34:47 +0000
Message-ID: <107489.patch.6e24e3edd897@nixpkgs.nixlore.dev>
In-Reply-To: <107489@nixpkgs.nixlore.dev>
References: <107489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107489/commits/6e24e3edd8976ab3811f1540e8ea2b4ee55d7713
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pipewire/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index c9697ee1a424..ce328f317c51 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
     "lib"
     "pulse"
     "jack"
+    "gstreamer"
     "dev"
     "doc"
     "installedTests"
@@ -119,6 +120,7 @@ stdenv.mkDerivation rec {
     moveToOutput "share/systemd/user/pipewire-pulse.*" "$pulse"
     moveToOutput "lib/systemd/user/pipewire-pulse.*" "$pulse"
     moveToOutput "bin/pipewire-pulse" "$pulse"
+    moveToOutput "lib/gstreamer-1.0/*" "$gstreamer"
   '';
 
   passthru.tests = {

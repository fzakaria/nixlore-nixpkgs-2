From: "maxice8" <thinkabit.ukim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ydotool: minor fixes
Date: Mon, 28 Mar 2022 09:10:36 +0000
Message-ID: <166050.patch.71f317a90d1d@nixpkgs.nixlore.dev>
In-Reply-To: <166050@nixpkgs.nixlore.dev>
References: <166050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166050/commits/71f317a90d1d18873c50b60c104b58324a1fde37
X-GitHub-Login: maxice8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fix the ExecReload= on the systemd service to point to the proper
  `kill` binary to send the HUP signal for ydotoold to reload.
- Don't use pkg-config (it doesn't seem to be necessary).
- move `scdoc` to `nativeBuildInputs=` as it is executed during
  the build process to create the manapages, so it should be
  installed in the native build-machine arch.
---
 pkgs/tools/wayland/ydotool/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/wayland/ydotool/default.nix b/pkgs/tools/wayland/ydotool/default.nix
index 8d55233638ec..4227c3404136 100644
--- a/pkgs/tools/wayland/ydotool/default.nix
+++ b/pkgs/tools/wayland/ydotool/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, cmake, scdoc }:
+{ lib, stdenv, fetchFromGitHub, cmake, scdoc, util-linux }:
 
 stdenv.mkDerivation rec {
   pname = "ydotool";
@@ -11,10 +11,14 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-maXXGCqB8dkGO8956hsKSwM4HQdYn6z1jBFENQ9sKcA=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [
-    scdoc
-  ];
+  nativeBuildInputs = [ cmake scdoc ];
+
+  # fix call of /usr/bin/kill in the systemd service
+  # this is used for reloading the service
+  postInstall = ''
+    substituteInPlace ${placeholder "out"}/lib/systemd/user/ydotool.service \
+      --replace /usr/bin/kill "${util-linux}/bin/kill"
+  '';
 
   meta = with lib; {
     inherit (src.meta) homepage;

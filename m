From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] pulseaudio: add source build workaround
Date: Mon, 26 Oct 2020 19:55:16 +0000
Message-ID: <101787.patch.cb2c177714d5@nixpkgs.nixlore.dev>
In-Reply-To: <101787@nixpkgs.nixlore.dev>
References: <101787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101787/commits/cb2c177714d5c57bf840414e55ece1d8555d53af
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pulseaudio/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index 5b5d7d51262f..1fb55e053523 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -50,6 +50,9 @@
 , # Whether to build only the library.
   libOnly ? false
 
+# Building from Git source
+, fromGit ? false
+
 , CoreServices
 , AudioUnit
 , Cocoa
@@ -71,6 +74,11 @@ stdenv.mkDerivation rec {
     ./correct-ldflags.patch
   ];
 
+  # Says it should be v${version} but it's parsing logic is broken
+  preConfigure = lib.optionalString fromGit ''
+    sed -i "s@version : run_command.*@version: '${version}',@" meson.build
+  '';
+
   nativeBuildInputs = [
     gettext
     makeWrapper

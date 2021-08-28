From: "Matthew Leach" <dev@mattleach.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] portaudio: remove -Wno-error=* by disabling -Werror
Date: Sat, 28 Aug 2021 20:50:08 +0000
Message-ID: <136060.patch.aa8786158116@nixpkgs.nixlore.dev>
In-Reply-To: <136060@nixpkgs.nixlore.dev>
References: <136060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136060/commits/aa8786158116ab573b235242cff0b54eb70d9208
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/portaudio/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
index a178cc092ea6..9a43d5a921e5 100644
--- a/pkgs/development/libraries/portaudio/default.nix
+++ b/pkgs/development/libraries/portaudio/default.nix
@@ -23,8 +23,9 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--disable-mac-universal" "--enable-cxx" ];
 
-  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang ("-Wno-error=deprecated-declarations -Wno-error=nullability-completeness-on-arrays"
-    + lib.optionalString (lib.versionAtLeast stdenv.cc.version "11") " -Wno-error=implicit-const-int-float-conversion");
+  postConfigure = ''
+    substituteInPlace Makefile --replace "-Werror" ""
+  '';
 
   propagatedBuildInputs = lib.optionals stdenv.isDarwin [ AudioUnit AudioToolbox CoreAudio CoreServices Carbon ];
 

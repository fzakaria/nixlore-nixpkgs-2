From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portaudio: reinstate -Wno-error=implicit-const-int-float-conversion
Date: Mon, 26 Jul 2021 06:50:57 +0000
Message-ID: <131550.patch.26c45d1d6971@nixpkgs.nixlore.dev>
In-Reply-To: <131550@nixpkgs.nixlore.dev>
References: <131550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131550/commits/26c45d1d6971f2bde6acfea78d10f15c08873b8e
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required on more recent clang versions (as used on aarch64).
---
 pkgs/development/libraries/portaudio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
index 4666850c5849..a178cc092ea6 100644
--- a/pkgs/development/libraries/portaudio/default.nix
+++ b/pkgs/development/libraries/portaudio/default.nix
@@ -23,7 +23,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--disable-mac-universal" "--enable-cxx" ];
 
-  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=deprecated-declarations -Wno-error=nullability-completeness-on-arrays";
+  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang ("-Wno-error=deprecated-declarations -Wno-error=nullability-completeness-on-arrays"
+    + lib.optionalString (lib.versionAtLeast stdenv.cc.version "11") " -Wno-error=implicit-const-int-float-conversion");
 
   propagatedBuildInputs = lib.optionals stdenv.isDarwin [ AudioUnit AudioToolbox CoreAudio CoreServices Carbon ];
 

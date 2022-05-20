From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metersLv2: 0.9.10 -> 0.9.20
Date: Fri, 20 May 2022 17:29:22 +0000
Message-ID: <173791.patch.280b0bab0915@nixpkgs.nixlore.dev>
In-Reply-To: <173791@nixpkgs.nixlore.dev>
References: <173791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173791/commits/280b0bab0915fd5bdf77fa42364a416b2ceda04e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/meters_lv2/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/meters_lv2/default.nix b/pkgs/applications/audio/meters_lv2/default.nix
index 86c7e64a6e64..32802eebb88c 100644
--- a/pkgs/applications/audio/meters_lv2/default.nix
+++ b/pkgs/applications/audio/meters_lv2/default.nix
@@ -14,8 +14,8 @@
 
 stdenv.mkDerivation rec {
   pname = "meters.lv2";
-  version = "0.9.10";
-  robtkVersion = "0.6.2";
+  version = "0.9.20";
+  robtkVersion = "0.7.5";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ lv2 libGLU libGL gtk2 cairo pango fftwFloat libjack2 ];
@@ -24,14 +24,14 @@ stdenv.mkDerivation rec {
     owner = "x42";
     repo = "meters.lv2";
     rev = "v${version}";
-    sha256 = "sha256-u2KIsaia0rAteQoEh6BLNCiRHFufHYF95z6J/EMgeSE=";
+    sha256 = "sha256-eGXTbE83bJEDqTBltL6ZX9qa/OotCFmUxpE/aLqGELU=";
   };
 
   robtkSrc = fetchFromGitHub {
     owner = "x42";
     repo = "robtk";
     rev = "v${robtkVersion}";
-    sha256 = "sha256-zeRMobfKW0+wJwYVem74tglitkI6DSoK75Auywcu4Tw=";
+    sha256 = "sha256-L1meipOco8esZl+Pgqgi/oYVbhimgh9n8p9Iqj3dZr0=";
   };
 
   postUnpack = ''
@@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
     ln -s ${robtkSrc} $sourceRoot/robtk
   '';
 
+  postPatch = ''
+    substituteInPlace Makefile --replace "-msse -msse2 -mfpmath=sse" ""
+  ''; # remove x86-specific flags
+
   meter_VERSION = version;
   enableParallelBuilding = true;
   makeFlags = [ "PREFIX=${placeholder "out"}" ];

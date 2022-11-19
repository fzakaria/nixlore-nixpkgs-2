From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sony-headphones-client: fix build for aarch64
Date: Sat, 19 Nov 2022 21:42:36 +0000
Message-ID: <201971.patch.7fa49a7ccb49@nixpkgs.nixlore.dev>
In-Reply-To: <201971@nixpkgs.nixlore.dev>
References: <201971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201971/commits/7fa49a7ccb4957aa93019a763eaad84979c36242
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/sony-headphones-client/default.nix         | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/audio/sony-headphones-client/default.nix b/pkgs/applications/audio/sony-headphones-client/default.nix
index c4491cd2a0dc..4c9a550eb738 100644
--- a/pkgs/applications/audio/sony-headphones-client/default.nix
+++ b/pkgs/applications/audio/sony-headphones-client/default.nix
@@ -7,8 +7,9 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "Plutoberth";
     repo = "SonyHeadphonesClient";
-    rev = "v${version}";
-    hash = "sha256-0DQanrglJiGsN8qQ5KxkL8I+Fpt1abeeuKiM8v9GclM=";
+    # rev = "v${version}";
+    rev = "c8f60c030bfe1987415d05241a6839648d40b358"; # include aarch64 patch
+    hash = "sha256-xRbPFaPlO5hyDQJyM4Pf56icRcJAL9H46Ep+hcl3DUg=";
     fetchSubmodules = true;
   };
 
@@ -19,11 +20,6 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-Wno-dev" ];
 
-  postPatch = ''
-    substituteInPlace Constants.h \
-      --replace "UNKNOWN = -1" "// UNKNOWN removed since it doesn't fit in char"
-  '';
-
   installPhase = ''
     runHook preInstall
     install -Dm755 -t $out/bin SonyHeadphonesClient
@@ -37,7 +33,7 @@ stdenv.mkDerivation rec {
       icon = "SonyHeadphonesClient";
       desktopName = "Sony Headphones Client";
       comment = "A client recreating the functionality of the Sony Headphones app";
-      categories = [ "Audio" "Mixer" ];
+      categories = [ "Audio" "AudioVideo" "Mixer" ];
     })
   ];
 

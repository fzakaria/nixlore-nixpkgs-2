From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] manrope: 3 -> 4.505
Date: Sun, 02 Apr 2023 03:50:48 +0000
Message-ID: <224314.patch.ca228108559b@nixpkgs.nixlore.dev>
In-Reply-To: <224314@nixpkgs.nixlore.dev>
References: <224314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224314/commits/ca228108559b05a6f3a7a3d0422cc7c7a573b1f8
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/manrope/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/manrope/default.nix b/pkgs/data/fonts/manrope/default.nix
index 7c9ab17a79d1..3f8978b08140 100644
--- a/pkgs/data/fonts/manrope/default.nix
+++ b/pkgs/data/fonts/manrope/default.nix
@@ -2,19 +2,26 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "manrope";
-  version = "3";
+  version = "4.505";
 
   src = fetchFromGitHub {
     owner = "sharanda";
     repo = pname;
-    rev = "3bd68c0c325861e32704470a90dfc1868a5c37e9";
-    hash = "sha256-Gm7mUD/Ud2Rf8mA3jwUL7RE8clCmb6SETOskuj6r1sw=";
+    rev = "d79b66b10608610692d59f4107791d249d244416"; # no tags in repo
+    hash = "sha256-dxnCOkPUEG0knSekolx2+SGJR81vRK0wUrbzGH4KGD0=";
   };
 
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  doCheck = false;
+  dontFixup = true;
+
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 -t $out/share/fonts/opentype "desktop font"/*
+    install -Dm644 fonts/otf/*.otf -t $out/share/fonts/opentype
+    install -Dm644 fonts/ttf/*.ttf fonts/variable/*.ttf -t $out/share/fonts/truetype
 
     runHook postInstall
   '';

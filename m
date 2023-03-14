From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] alsa-tools: activate hwmixvolume
Date: Tue, 14 Mar 2023 02:31:11 +0000
Message-ID: <221105.patch.e6084b612bd1@nixpkgs.nixlore.dev>
In-Reply-To: <221105@nixpkgs.nixlore.dev>
References: <221105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221105/commits/e6084b612bd1cba95a4eb4f9791970b5bdf46082
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs Python to work.
---
 pkgs/os-specific/linux/alsa-project/alsa-tools/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/alsa-project/alsa-tools/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-tools/default.nix
index 030f18774702..5a00e51d890d 100644
--- a/pkgs/os-specific/linux/alsa-project/alsa-tools/default.nix
+++ b/pkgs/os-specific/linux/alsa-project/alsa-tools/default.nix
@@ -6,6 +6,7 @@
 , gtk2
 , gtk3
 , pkg-config
+, python3
 }:
 
 stdenv.mkDerivation (self: {
@@ -19,6 +20,7 @@ stdenv.mkDerivation (self: {
 
   nativeBuildInputs = [
     pkg-config
+    python3
   ];
 
   buildInputs = [
@@ -38,7 +40,7 @@ stdenv.mkDerivation (self: {
     "hdspconf"
     "hdsploader"
     "hdspmixer"
-    # "hwmixvolume" # needs Python
+    "hwmixvolume"
     "ld10k1"
     # "qlo10k1" # needs Qt
     "mixartloader"

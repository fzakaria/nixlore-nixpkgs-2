From: "Julian K. Arni" <jkarni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipu6-camera-bin: fix broken install phase
Date: Thu, 16 Mar 2023 15:19:43 +0000
Message-ID: <221500.patch.5c83ed37807d@nixpkgs.nixlore.dev>
In-Reply-To: <221500@nixpkgs.nixlore.dev>
References: <221500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221500/commits/5c83ed37807de499542514584127399aa5c48bfa
X-GitHub-Login: jkarni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to install the package via environment.systemPackages, as
describe in #212799, otherwise failed with a non-existent directory
error.
---
 pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix b/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
index b8c9d9d0d436..b9b84902fe2f 100644
--- a/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
+++ b/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation {
       include \
       $out/
 
+    mkdir -p $out/share/doc
     install -D ../LICENSE $out/share/doc
 
     runHook postInstall

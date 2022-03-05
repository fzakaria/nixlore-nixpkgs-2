From: "Babbaj" <babbaj45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] looking-glass-client: disable native optimizations
Date: Sat, 05 Mar 2022 06:56:17 +0000
Message-ID: <162856.patch.8189171d0226@nixpkgs.nixlore.dev>
In-Reply-To: <162856@nixpkgs.nixlore.dev>
References: <162856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162856/commits/8189171d0226ded0819a399e94f50bc532ae50cd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d6fa5a0eceacd7d1889ad6a64f647a3f4ef0ac7)
---
 .../virtualization/looking-glass-client/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
index 0d158cc3f96f..a17e8168aff8 100644
--- a/pkgs/applications/virtualization/looking-glass-client/default.nix
+++ b/pkgs/applications/virtualization/looking-glass-client/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     wayland wayland-protocols
   ];
 
-  NIX_CFLAGS_COMPILE = "-mavx"; # Fix some sort of AVX compiler problem.
+  cmakeFlags = [ "-DOPTIMIZE_FOR_NATIVE=OFF" ];
 
   postUnpack = ''
     echo $version > source/VERSION

From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-direnv: use nix_2_4
Date: Tue, 30 Nov 2021 10:04:29 +0000
Message-ID: <147998.patch.5f9bb7f371d9@nixpkgs.nixlore.dev>
In-Reply-To: <147998@nixpkgs.nixlore.dev>
References: <147998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147998/commits/5f9bb7f371d992fd35db06ec5ec1f5ce86237587
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/147974
---
 pkgs/tools/misc/nix-direnv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
index 1873cc60557d..20eb6c781998 100644
--- a/pkgs/tools/misc/nix-direnv/default.nix
+++ b/pkgs/tools/misc/nix-direnv/default.nix
@@ -3,12 +3,12 @@
 , fetchFromGitHub
 , gnugrep
 , nixStable
-, nixUnstable
+, nix_2_4
 , enableFlakes ? false
 }:
 
 let
-  nix = if enableFlakes then nixUnstable else nixStable;
+  nix = if enableFlakes then nix_2_4 else nixStable;
 in
 stdenv.mkDerivation rec {
   pname = "nix-direnv";

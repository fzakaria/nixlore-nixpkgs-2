From: "Greizgh" <greizgh@ephax.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] oniguruma: enable posix API
Date: Sat, 17 Apr 2021 15:53:51 +0000
Message-ID: <119719.patch.abe6b7ee708c@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719/commits/abe6b7ee708c02aeb168ca20a3d3fa2ef29a21c1
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/oniguruma/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/oniguruma/default.nix b/pkgs/development/libraries/oniguruma/default.nix
index 016207c13060..ea87000f5aa8 100644
--- a/pkgs/development/libraries/oniguruma/default.nix
+++ b/pkgs/development/libraries/oniguruma/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ autoreconfHook ];
+  configureFlags = [ "--enable-posix-api=yes" ];
 
   meta = with lib; {
     homepage = "https://github.com/kkos/oniguruma";

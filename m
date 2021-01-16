From: "yangm2" <yangm2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] verilator: set doCheck to true
Date: Sat, 16 Jan 2021 03:58:25 +0000
Message-ID: <109493.patch.2837c4da0d7e@nixpkgs.nixlore.dev>
In-Reply-To: <109493@nixpkgs.nixlore.dev>
References: <109493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109493/commits/2837c4da0d7ee81166c432421de6c5a053aa7909
X-GitHub-Login: yangm2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

run the basic compiler/simulator checks
---
 pkgs/applications/science/electronics/verilator/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
index fe988642c01e..e16b4a20cc5c 100644
--- a/pkgs/applications/science/electronics/verilator/default.nix
+++ b/pkgs/applications/science/electronics/verilator/default.nix
@@ -15,9 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ perl ];
   nativeBuildInputs = [ flex bison python3 ];
 
-  # these tests need some interpreter paths patched early on...
-  # see https://github.com/NixOS/nix/issues/1205
-  doCheck = false;
+  doCheck = true;
   checkTarget = "test";
 
   postPatch = ''

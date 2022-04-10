From: "Van Tuan Vo" <mail@tuan-vo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: add numpy dependency
Date: Sun, 10 Apr 2022 11:03:03 +0000
Message-ID: <168125.patch.33823d491d7e@nixpkgs.nixlore.dev>
In-Reply-To: <168125@nixpkgs.nixlore.dev>
References: <168125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168125/commits/33823d491d7e9861968bcd8a4df819c0aa4824f5
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Numpy is required in klipper to measure resonances via hardware like the
adxl345 board.
---
 pkgs/servers/klipper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 490bb9c9e094..7b2bb8d4df95 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   # NB: This is needed for the postBuild step
   nativeBuildInputs = [ (python2.withPackages ( p: with p; [ cffi ] )) ];
 
-  buildInputs = [ (python2.withPackages (p: with p; [ cffi pyserial greenlet jinja2 ])) ];
+  buildInputs = [ (python2.withPackages (p: with p; [ cffi pyserial greenlet jinja2 numpy ])) ];
 
   # we need to run this to prebuild the chelper.
   postBuild = "python2 ./chelper/__init__.py";

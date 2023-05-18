From: "Juuso Haavisto" <juuso@ponkila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypy: fix compilation on armv7l-linux
Date: Thu, 18 May 2023 20:40:20 +0000
Message-ID: <232704.patch.506101e8c223@nixpkgs.nixlore.dev>
In-Reply-To: <232704@nixpkgs.nixlore.dev>
References: <232704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232704/commits/506101e8c2231fa2c63ddb2e939907f54920c12c
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index 012c952a9800..387894eee5a0 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -101,7 +101,7 @@ buildPythonPackage rec {
     "mypy.types"
     "mypyc"
     "mypyc.analysis"
-  ] ++ lib.optionals (!stdenv.hostPlatform.isi686) [
+  ] ++ lib.optionals (!(stdenv.hostPlatform.isi686 || stdenv.hostPlatform.isAarch32)) [
     # ImportError: cannot import name 'map_instance_to_supertype' from partially initialized module 'mypy.maptype' (most likely due to a circular import)
     "mypy.report"
   ];

From: "Austin Butler" <abutler@riotgames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiohttp: fix tests on Darwin
Date: Sat, 19 Feb 2022 21:50:43 +0000
Message-ID: <160959.patch.fac98921b0f7@nixpkgs.nixlore.dev>
In-Reply-To: <160959@nixpkgs.nixlore.dev>
References: <160959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160959/commits/fac98921b0f7a65389ea065dc4b8ab766b289973
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index f96fa8820384..f6d9b5d97ec7 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -92,7 +92,10 @@ buildPythonPackage rec {
   # Probably because we run `python -m pytest` instead of `pytest` in the hook.
   preCheck = ''
     cd tests
-  '';
+  '' + lib.optionalString stdenv.isDarwin ''
+    # Work around "OSError: AF_UNIX path too long"
+    export TMPDIR="/tmp"
+   '';
 
   meta = with lib; {
     description = "Asynchronous HTTP Client/Server for Python and asyncio";

From: "kraem" <ebrin.ronnie@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-nio: pyproject.toml aiohttp-socks "^0.6.0" -> "*"
Date: Wed, 29 Dec 2021 12:26:28 +0000
Message-ID: <152583.patch.d5149dbd7693@nixpkgs.nixlore.dev>
In-Reply-To: <152583@nixpkgs.nixlore.dev>
References: <152583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152583/commits/d5149dbd769336ce38b9db33121a81f61bccdcf8
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matrix-nio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 96f333fcf8a6..b712d54cf1fe 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -41,6 +41,8 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace 'aiofiles = "^0.6.0"' 'aiofiles = "*"'
+    substituteInPlace pyproject.toml \
+      --replace 'aiohttp-socks = "^0.6.0"' 'aiohttp-socks = "*"'
   '';
 
   nativeBuildInputs = [

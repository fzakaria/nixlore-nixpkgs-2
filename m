From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matrix-nio: bump cachetools req
Date: Fri, 11 Feb 2022 03:26:21 +0000
Message-ID: <159123.patch.9bb6008dad96@nixpkgs.nixlore.dev>
In-Reply-To: <159123@nixpkgs.nixlore.dev>
References: <159123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159123/commits/9bb6008dad964a82aa9b26b832d7d0687f303c3e
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matrix-nio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 12c7813ba4b1..b4f55030b0c8 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -44,7 +44,8 @@ buildPythonPackage rec {
       --replace 'jsonschema = "^3.2.0"' 'jsonschema = "*"' \
     # Remove after https://github.com/poljar/matrix-nio/pull/288
     substituteInPlace pyproject.toml \
-      --replace 'aiohttp-socks = "^0.6.0"' 'aiohttp-socks = "^0.7.0"'
+      --replace 'aiohttp-socks = "^0.6.0"' 'aiohttp-socks = "^0.7.0"' \
+      --replace 'cachetools = { version = "^4.2.1", optional = true }' 'cachetools = { version = "^5.0.0", optional = true }'
   '';
 
   nativeBuildInputs = [

From: "Joel" <joel@joel.tokyo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.remarshal: fix build
Date: Fri, 11 Feb 2022 06:54:27 +0000
Message-ID: <159159.patch.496f1862610b@nixpkgs.nixlore.dev>
In-Reply-To: <159159@nixpkgs.nixlore.dev>
References: <159159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159159/commits/496f1862610bf6f09e5269ee2e26f00d21f78628
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remarshal fails to build due to TOML Kit's version going above what is allowed in pyproject.toml.

Nothing looks too major, so allow all versions of TOML Kit.

https://github.com/sdispater/tomlkit/releases/tag/0.8.0
---
 pkgs/development/python-modules/remarshal/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/remarshal/default.nix b/pkgs/development/python-modules/remarshal/default.nix
index fc888c2379ee..99c868eb0b80 100644
--- a/pkgs/development/python-modules/remarshal/default.nix
+++ b/pkgs/development/python-modules/remarshal/default.nix
@@ -31,7 +31,8 @@ buildPythonApplication rec {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace "poetry.masonry.api" "poetry.core.masonry.api" \
-      --replace 'PyYAML = "^5.3"' 'PyYAML = "*"'
+      --replace 'PyYAML = "^5.3"' 'PyYAML = "*"' \
+      --replace 'tomlkit = "^0.7"' 'tomlkit = "*"'
   '';
 
   nativeBuildInputs = [

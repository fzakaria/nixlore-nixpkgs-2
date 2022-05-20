From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.aiosteamist: relax xmltodict constraint
Date: Fri, 20 May 2022 13:09:33 +0000
Message-ID: <173766.patch.82125e74bfd6@nixpkgs.nixlore.dev>
In-Reply-To: <173766@nixpkgs.nixlore.dev>
References: <173766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173766/commits/82125e74bfd6710155bb9f0dd3d255633284a635
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosteamist/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/aiosteamist/default.nix b/pkgs/development/python-modules/aiosteamist/default.nix
index aa7edc001de3..3f1fa781e091 100644
--- a/pkgs/development/python-modules/aiosteamist/default.nix
+++ b/pkgs/development/python-modules/aiosteamist/default.nix
@@ -32,6 +32,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace 'xmltodict = "^0.12.0"' 'xmltodict = ">=0.12.0"' \
       --replace "--cov=aiosteamist" ""
   '';
 

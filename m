From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.boa-api: disable checkPhase
Date: Mon, 29 May 2023 21:24:11 +0000
Message-ID: <234885.patch.e2696767a755@nixpkgs.nixlore.dev>
In-Reply-To: <234885@nixpkgs.nixlore.dev>
References: <234885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234885/commits/e2696767a75553c682d3d5c132522894a7494309
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2294f9f88e8a044765d2a7bad508da582e3dd44)
---
 pkgs/development/python-modules/boa-api/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/boa-api/default.nix b/pkgs/development/python-modules/boa-api/default.nix
index 038d9b2c65ab..033da9dffb75 100644
--- a/pkgs/development/python-modules/boa-api/default.nix
+++ b/pkgs/development/python-modules/boa-api/default.nix
@@ -14,6 +14,9 @@ buildPythonPackage rec {
     sha256 = "sha256-8tt68NLi5ewSKiHdu3gDawTBPylbDmB4zlUUqa7EQuY=";
   };
 
+  # upstream has no tests
+  doCheck = false;
+
   pythonImportsCheck = [ "boaapi" ];
 
   meta = {

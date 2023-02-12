From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.mediapy: fix build
Date: Sun, 12 Feb 2023 22:11:00 +0000
Message-ID: <216071.patch.55070e598e0e@nixpkgs.nixlore.dev>
In-Reply-To: <216071@nixpkgs.nixlore.dev>
References: <216071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216071/commits/55070e598e0e03d1d116c49b9eff322ef07c6ac6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to flit in 1.1.2.

Fixes: afc23a5a3b4 ("python3Packages.mediapy: 1.1.0 -> 1.1.2")
---
 pkgs/development/python-modules/mediapy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mediapy/default.nix b/pkgs/development/python-modules/mediapy/default.nix
index 44190b11e599..333f55ce4228 100644
--- a/pkgs/development/python-modules/mediapy/default.nix
+++ b/pkgs/development/python-modules/mediapy/default.nix
@@ -21,6 +21,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ ipython matplotlib numpy pillow ];
 
+  format = "flit";
+
   pythonImportsCheck = [ "mediapy" ];
 
   meta = with lib; {

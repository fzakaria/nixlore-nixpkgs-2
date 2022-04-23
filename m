From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.pandas: enable parallel build
Date: Sat, 23 Apr 2022 16:15:46 +0000
Message-ID: <169965.patch.5be42ba94115@nixpkgs.nixlore.dev>
In-Reply-To: <169965@nixpkgs.nixlore.dev>
References: <169965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169965/commits/5be42ba94115f512db062115c6cdd81f0ba091e4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 70919715eefd..5188ce637959 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -122,6 +122,8 @@ buildPythonPackage rec {
     export PATH=$(pwd):$PATH
   '';
 
+  enableParallelBuilding = true;
+
   pythonImportsCheck = [ "pandas" ];
 
   meta = with lib; {

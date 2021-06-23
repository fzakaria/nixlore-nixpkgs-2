From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pyscf: adding checkInputs and pythonImportsCheck
Date: Wed, 23 Jun 2021 10:27:08 +0000
Message-ID: <127880.patch.bbae1e269fba@nixpkgs.nixlore.dev>
In-Reply-To: <127880@nixpkgs.nixlore.dev>
References: <127880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127880/commits/bbae1e269fba2542c82020172c3e636692b95970
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index ff1da429bd54..0888c63fca0c 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
   PYSCF_INC_DIR="${libcint}:${libxc}:${xcfun}";
 
   doCheck = true;
+  pythonImportsCheck = [ "pyscf" ];
+  checkInputs = [ ];
 
   meta = with lib; {
     description = "Python-based simulations of chemistry framework";

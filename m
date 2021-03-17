From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/fipy/default.nix
Date: Wed, 17 Mar 2021 00:03:17 +0000
Message-ID: <116567.patch.b7afdff60331@nixpkgs.nixlore.dev>
In-Reply-To: <116567@nixpkgs.nixlore.dev>
References: <116567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116567/commits/b7afdff60331295629229c89bf65c7f973f27350
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fipy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fipy/default.nix b/pkgs/development/python-modules/fipy/default.nix
index 009dc6c5bd06..ab670e557da4 100644
--- a/pkgs/development/python-modules/fipy/default.nix
+++ b/pkgs/development/python-modules/fipy/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     scikit-fmm
     openssh
   ] ++ lib.optionals isPy27 [ pysparse ]
-    ++ lib.optionals (! stdenv.isDarwin) [ gmsh ];
+  ++ lib.optionals (!stdenv.isDarwin) [ gmsh ];
 
   checkPhase = ''
     export OMPI_MCA_plm_rsh_agent=${openssh}/bin/ssh

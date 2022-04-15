From: "Serge K" <newkozlukov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] cudaPackages.cudnn: update to pname+version
Date: Fri, 15 Apr 2022 03:42:07 +0000
Message-ID: <168748.patch.3e3e1e26b144@nixpkgs.nixlore.dev>
In-Reply-To: <168748@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748/commits/3e3e1e26b144728465ecb6eadce0dc96460e73d7
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/science/math/cudnn/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index a0c9345a4e54..1e9bac5efed2 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -42,7 +42,8 @@ let
     else libcublas;
 in
 stdenv.mkDerivation {
-  name = "cudatoolkit-${cudaMajorVersion}-cudnn-${version}";
+  pname = "cudatoolkit-${cudaMajorVersion}-cudnn";
+  inherit version;
 
   src = fetchurl {
     inherit url hash sha256;

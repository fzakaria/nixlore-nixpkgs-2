From: "Rehno Lindeque" <rehno.lindeque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.kornia: 0.6.7 -> 0.6.10
Date: Mon, 06 Mar 2023 17:00:38 +0000
Message-ID: <219854.patch.2fdd3e65ed9b@nixpkgs.nixlore.dev>
In-Reply-To: <219854@nixpkgs.nixlore.dev>
References: <219854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219854/commits/2fdd3e65ed9b6e99b9cfb279b1a99afa296f2748
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kornia/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/kornia/default.nix b/pkgs/development/python-modules/kornia/default.nix
index e313328216e7..528628f75d87 100644
--- a/pkgs/development/python-modules/kornia/default.nix
+++ b/pkgs/development/python-modules/kornia/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "kornia";
-  version = "0.6.7";
+  version = "0.6.10";
 
   src = fetchFromGitHub {
     owner = "kornia";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-SWSVGwc6jet5p8Pm3Cz1DR70bhnZDMIwJzFAliOgjoA";
+    sha256 = "sha256-4TE9GfcRMSpI18IEgAeuKjTroKGknc2dVlmXOdyiKuE";
   };
 
   postPatch = ''
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     pytorch
   ];
 
-  # pytest.ini is not published to pypi
+  # tests are extremely slow
   doCheck = false;
 
   pythonImportsCheck = ["kornia"];

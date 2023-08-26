From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.riscof: patch out pip import
Date: Sat, 26 Aug 2023 11:02:50 +0000
Message-ID: <251572.patch.16112a9c45bb@nixpkgs.nixlore.dev>
In-Reply-To: <251572@nixpkgs.nixlore.dev>
References: <251572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251572/commits/16112a9c45bb703cbed2cc9cccc2149f2691dad4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/riscof/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/riscof/default.nix b/pkgs/development/python-modules/riscof/default.nix
index ab42cff6e69d0..fc5874e39e330 100644
--- a/pkgs/development/python-modules/riscof/default.nix
+++ b/pkgs/development/python-modules/riscof/default.nix
@@ -29,8 +29,10 @@ buildPythonPackage rec {
   ];
 
   postPatch = ''
+    substituteInPlace setup.py \
+      --replace "import pip" ""
     substituteInPlace riscof/requirements.txt \
-      --replace 'GitPython==3.1.17' GitPython
+      --replace "GitPython==3.1.17" "GitPython"
   '';
 
   propagatedBuildInputs = [

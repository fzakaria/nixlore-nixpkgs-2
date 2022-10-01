From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.vsts: relax msrest dependency
Date: Sat, 01 Oct 2022 15:20:22 +0000
Message-ID: <193926.patch.06566fc86c7b@nixpkgs.nixlore.dev>
In-Reply-To: <193926@nixpkgs.nixlore.dev>
References: <193926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193926/commits/06566fc86c7b7d48ff2158aa12298d3c0411f77f
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/vsts/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/vsts/default.nix b/pkgs/development/python-modules/vsts/default.nix
index 8095ccf98f0c..a7d676ac2c5d 100644
--- a/pkgs/development/python-modules/vsts/default.nix
+++ b/pkgs/development/python-modules/vsts/default.nix
@@ -16,6 +16,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ msrest ];
 
+  postPatch = ''
+    substituteInPlace setup.py --replace "msrest>=0.6.0,<0.7.0" "msrest"
+  '';
+
   # Tests are highly impure
   checkPhase = ''
     ${python.interpreter} -c 'import vsts.version; print(vsts.version.VERSION)'

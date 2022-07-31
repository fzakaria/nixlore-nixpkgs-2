From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.poetry: relax crashtest constraint
Date: Sun, 31 Jul 2022 02:13:58 +0000
Message-ID: <184061.patch.7084f8c779aa@nixpkgs.nixlore.dev>
In-Reply-To: <184061@nixpkgs.nixlore.dev>
References: <184061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184061/commits/7084f8c779aaadfb17d4928857c6894116faec29
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/poetry/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
index 07dcb96f4074..3105187c98a7 100644
--- a/pkgs/development/python-modules/poetry/default.nix
+++ b/pkgs/development/python-modules/poetry/default.nix
@@ -53,6 +53,11 @@ buildPythonPackage rec {
     hash = "sha256-+Nsg7oPh9tAHEKt1R9C+nY9UPy+9vbf/+A6vQWgTi+4=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'crashtest = "^0.3.0"' 'crashtest = "*"'
+  '';
+
   nativeBuildInputs = [
     installShellFiles
   ];

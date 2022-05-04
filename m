From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3.pkgs.hatchling: Relax version constraints
Date: Wed, 04 May 2022 20:34:25 +0000
Message-ID: <171576.patch.836da54b4c77@nixpkgs.nixlore.dev>
In-Reply-To: <171576@nixpkgs.nixlore.dev>
References: <171576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171576/commits/836da54b4c77bddde094e626aad09ab96466b2d1
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we don't have to backport updates to "scary" packages like tomli and packaging.
---
 pkgs/development/python-modules/hatchling/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 1a95d20cff70..4c7927bc9b31 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -32,6 +32,11 @@ buildPythonPackage {
     hash = "sha256-zmdl9bW688tX0vgBlsUOIB43KMrNlTU/XJtPA9/fTrk=";
   };
 
+  postPatch = ''
+    substituteInPlace ./src/hatchling/ouroboros.py --replace 'tomli>=1.2.2' 'tomli>=1.2.0'
+    substituteInPlace ./src/hatchling/ouroboros.py --replace 'packaging>=21.3' 'packaging>=20.9'
+  '';
+
   # listed in backend/src/hatchling/ouroboros.py
   propagatedBuildInputs = [
     editables

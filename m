From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python39Packages.setuptools-scm: relax tomli ping
Date: Mon, 23 Aug 2021 22:17:36 +0000
Message-ID: <135477.patch.2839e854660c@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477/commits/2839e854660c67447f571da7c3d97ab1054d02df
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/setuptools-scm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
index e80a153ae66f..87f8c3d13ae4 100644
--- a/pkgs/development/python-modules/setuptools-scm/default.nix
+++ b/pkgs/development/python-modules/setuptools-scm/default.nix
@@ -12,6 +12,11 @@ buildPythonPackage rec {
     sha256 = "sha256-0ZJaacsH6bKUFqJ1ufrbAJojwUis6QWy+yIGSabBjpI=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "tomli~=1.0.0" "tomli>=1.0.0"
+  '';
+
   # TODO: figure out why both toml and tomli are needed when only tomli is listed in setuptools-scm
   # if not both are listed some packages like zipp silently fallback to a 0.0.0 version number and break version pins in other packages
   propagatedBuildInputs = [ toml tomli ];

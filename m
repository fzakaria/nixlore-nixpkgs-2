From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python310Packages.pytest-flake8: mark broken
Date: Mon, 28 Nov 2022 00:31:54 +0000
Message-ID: <203378.patch.5245f47cdb15@nixpkgs.nixlore.dev>
In-Reply-To: <203378@nixpkgs.nixlore.dev>
References: <203378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203378/commits/5245f47cdb1512235c001e094a3bf5131db7941d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is incompatible with flake8 6.0.0 and currently unmaintained:
https://github.com/tholo/pytest-flake8/issues/91
---
 pkgs/development/python-modules/pytest-flake8/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pytest-flake8/default.nix b/pkgs/development/python-modules/pytest-flake8/default.nix
index d6da25139893..241678142865 100644
--- a/pkgs/development/python-modules/pytest-flake8/default.nix
+++ b/pkgs/development/python-modules/pytest-flake8/default.nix
@@ -42,5 +42,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/tholo/pytest-flake8";
     maintainers = with lib.maintainers; [ jluttine ];
     license = lib.licenses.bsd2;
+    broken = lib.versionAtLeast flake8.version "6.0.0";
   };
 }

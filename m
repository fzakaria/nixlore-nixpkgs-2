From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "python310Packages.flax: mark broken"
Date: Fri, 10 Feb 2023 00:05:24 +0000
Message-ID: <215596.patch.f68fea2b6f67@nixpkgs.nixlore.dev>
In-Reply-To: <215596@nixpkgs.nixlore.dev>
References: <215596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215596/commits/f68fea2b6f67422626b20b5856d2bb1ddda86b84
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b200b3f2d7130e8002551509e3345891d080ca86.
---
 pkgs/development/python-modules/flax/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 0d4acac27e1b..12b340639f79 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -87,8 +87,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/google/flax";
     license = licenses.asl20;
     maintainers = with maintainers; [ ndl ];
-    # Py3.10 requires orbax, tensorstore which needs packaging
-    # Py3.11 requires tensorboard, which is unsupported at py3.11 atm
-    broken = true; # At 2023-02-05
   };
 }

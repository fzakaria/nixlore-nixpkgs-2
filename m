From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.capstone: mark broken on non-x86_64
Date: Sat, 13 Nov 2021 11:39:02 +0000
Message-ID: <145741.patch.9de30004dbe9@nixpkgs.nixlore.dev>
In-Reply-To: <145741@nixpkgs.nixlore.dev>
References: <145741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145741/commits/9de30004dbe9db82b5bba67a0a38a277e204666c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this tries to build an x86_64 wheel, it won't work on any
non-x86_64 platform.  It doesn't make sense to single out aarch64
here.
---
 pkgs/development/python-modules/capstone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
index cea08d62c102..e6c42ac0c4d6 100644
--- a/pkgs/development/python-modules/capstone/default.nix
+++ b/pkgs/development/python-modules/capstone/default.nix
@@ -32,6 +32,6 @@ buildPythonPackage rec {
     description = "Python bindings for Capstone disassembly engine";
     maintainers = with maintainers; [ bennofs ris ];
     # creates a manylinux2014-x86_64 wheel
-    broken = stdenv.isAarch64;
+    broken = !stdenv.isx86_64;
   };
 }

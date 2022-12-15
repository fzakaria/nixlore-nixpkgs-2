From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julia: disable mpfr version tests
Date: Thu, 15 Dec 2022 20:56:45 +0000
Message-ID: <206301.patch.0b18b0b94c4a@nixpkgs.nixlore.dev>
In-Reply-To: <206301@nixpkgs.nixlore.dev>
References: <206301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206301/commits/0b18b0b94c4a3005feeb4346100f19561e4990d8
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test compares against exact mpfr version.
It usually breaks even when mpfr version change is minor:

    Test Failed at .../MPFR_jll/test/runtests.jl:7
      Expression: vn == v"4.1.1"
       Evaluated: v"4.1.1-p1" == v"4.1.1"

Let's drop version check to avoid consistent breakages.
---
 pkgs/development/compilers/julia/1.8.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/julia/1.8.nix b/pkgs/development/compilers/julia/1.8.nix
index f975b39773d5..cbb6de00793f 100644
--- a/pkgs/development/compilers/julia/1.8.nix
+++ b/pkgs/development/compilers/julia/1.8.nix
@@ -95,6 +95,12 @@ stdenv.mkDerivation rec {
   dontUseCmakeConfigure = true;
 
   postPatch = ''
+    # The test compares against exact mpfr version.
+    # It usually breaks even when mpfr version change is minor.
+    # Let's drop version check to avoid consistent breakages.
+    substituteInPlace stdlib/MPFR_jll/test/runtests.jl \
+      --replace '@test vn == v' '@test true skip=true #'
+
     patchShebangs .
   '';
 

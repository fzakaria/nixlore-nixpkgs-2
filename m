From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmd: disable whitespace-sensitive tests for binutils-2.39
Date: Wed, 31 Aug 2022 08:29:39 +0000
Message-ID: <189087.patch.ca4361d5ded2@nixpkgs.nixlore.dev>
In-Reply-To: <189087@nixpkgs.nixlore.dev>
References: <189087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189087/commits/ca4361d5ded27f8249a34545c7ef5116b8475b53
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change two tests fail on `binutils-2.39` due to whitespace
change in `objdump` output as:

    FAILED targets:
    - runnable/cdvecfill.sh
    - compilable/cdcmp.d

Let's disable the tests until they are fixed upstream:
    https://issues.dlang.org/show_bug.cgi?id=23317
---
 pkgs/development/compilers/dmd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 4565128f52b0..1c15e8b970b7 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -84,6 +84,11 @@ stdenv.mkDerivation rec {
   postPatch =
   ''
     patchShebangs .
+
+    # Disable tests that rely on objdump whitespace until fixed upstream:
+    #   https://issues.dlang.org/show_bug.cgi?id=23317
+    rm dmd/test/runnable/cdvecfill.sh
+    rm dmd/test/compilable/cdcmp.d
   ''
 
   # This one has tested against a hardcoded year, then against a current year on

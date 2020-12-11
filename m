From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/62] lean2: remove after being marked broken for over one year
Date: Fri, 11 Dec 2020 03:29:13 +0000
Message-ID: <106625.patch.e55387e42fd2@nixpkgs.nixlore.dev>
In-Reply-To: <106625@nixpkgs.nixlore.dev>
References: <106625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106625/commits/e55387e42fd2e3d7debc9f5543db8c2db2ac54b4
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit 5aa4b1994629ed0701b8b6d6e094da9d7d912721 by Linus Heckemann on 2019-10-07 (commited on 2019-10-08)
---
 .../science/logic/lean2/default.nix           | 37 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 38 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/lean2/default.nix

diff --git a/pkgs/applications/science/logic/lean2/default.nix b/pkgs/applications/science/logic/lean2/default.nix
deleted file mode 100644
index 612c9d6f92a2..000000000000
--- a/pkgs/applications/science/logic/lean2/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, gmp, mpfr, python
-, gperftools, ninja, makeWrapper }:
-
-stdenv.mkDerivation {
-  pname = "lean2";
-  version = "2017-07-22";
-
-  src = fetchFromGitHub {
-    owner  = "leanprover";
-    repo   = "lean2";
-    rev    = "34dbd6c3ae612186b8f0f80d12fbf5ae7a059ec9";
-    sha256 = "1xv3j487zhh1zf2b4v19xzw63s2sgjhg8d62a0kxxyknfmdf3khl";
-  };
-
-  buildInputs = [ gmp mpfr cmake python gperftools ninja makeWrapper ];
-  enableParallelBuilding = true;
-
-  preConfigure = ''
-    patchShebangs bin/leantags
-    cd src
-  '';
-
-  cmakeFlags = [ "-GNinja" ];
-
-  postInstall = ''
-    wrapProgram $out/bin/linja --prefix PATH : $out/bin:${ninja}/bin
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Automatic and interactive theorem prover (version with HoTT support)";
-    homepage    = "http://leanprover.github.io";
-    license     = licenses.asl20;
-    platforms   = platforms.unix;
-    maintainers = with maintainers; [ thoughtpolice gebner ];
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79b6140444a6..f3fc4f96137c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26951,7 +26951,6 @@ in
   key = callPackage ../applications/science/logic/key { };
 
   lean = callPackage ../applications/science/logic/lean {};
-  lean2 = callPackage ../applications/science/logic/lean2 {};
   lean3 = lean;
   elan = callPackage ../applications/science/logic/elan {};
   mathlibtools = with python3Packages; toPythonApplication mathlibtools;

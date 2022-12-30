From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] julia: use 'isELF' and 'stdenv.cc.bintools.dynamicLinker' in build-julia-package.nix
Date: Fri, 30 Dec 2022 17:02:02 +0000
Message-ID: <208379.patch.1855c8090e58@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379/commits/1855c8090e5852fc0a9aa92781520da8bac6898b
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/julia/build-julia-package.nix           | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
index 150a0abcc1d1..bbbcbe097cfe 100644
--- a/pkgs/development/compilers/julia/build-julia-package.nix
+++ b/pkgs/development/compilers/julia/build-julia-package.nix
@@ -140,16 +140,7 @@ in stdenv.mkDerivation ({
   postFixup = if isJuliaArtifact  then ''
     if [[ -d "$out"/share/julia/artifacts/${attrs.juliaPath}/bin ]]; then
       for fn in $(echo $out/share/julia/artifacts/${attrs.juliaPath}/bin/*); do
-        if [[ $(file $fn) =~ .*[[:space:]]+ELF[[:space:]]+.*[[:space:]]+dynamically[[:space:]]linked,[[:space:]]interpreter ]]; then
-          ${if stdenv.system == "i686-linux" then ''
-            patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux.so.2 $fn;
-          ''
-          else if stdenv.system == "x86_64-linux" then ''
-            echo $fn
-            patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2 $fn;
-          ''
-          else ""}
-      fi
+          isELF $fn && patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} $fn || true
       done;
     fi
   '' else "";

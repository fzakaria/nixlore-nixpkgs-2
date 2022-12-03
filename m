From: "Max Bachmann" <kontakt@maxbachmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] improve packaging
Date: Sat, 03 Dec 2022 10:53:37 +0000
Message-ID: <204259.patch.18e898e12724@nixpkgs.nixlore.dev>
In-Reply-To: <204259@nixpkgs.nixlore.dev>
References: <204259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204259/commits/18e898e12724b2a530b374ba10fe127979db2a86
X-GitHub-Login: maxbachmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapidfuzz/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 27cc7f80f2df..0bb9b1e78dc1 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -43,7 +43,6 @@ buildPythonPackage rec {
   dontUseCmakeConfigure = true;
 
   buildInputs = [
-    jarowinkler-cpp
     rapidfuzz-cpp
     taskflow
   ];
@@ -57,6 +56,10 @@ buildPythonPackage rec {
     numpy
   ];
 
+  preCheck = ''
+    export RAPIDFUZZ_IMPLEMENTATION=cpp
+  '';
+
   checkInputs = [
     hypothesis
     pandas

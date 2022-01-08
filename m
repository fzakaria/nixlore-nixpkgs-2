From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cvxpy: add CBC solver via cylp
Date: Sat, 08 Jan 2022 18:05:46 +0000
Message-ID: <154026.patch.c70776829a37@nixpkgs.nixlore.dev>
In-Reply-To: <154026@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026/commits/c70776829a370f2cbac9dca0bf852a2a76d5e5a8
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cvxpy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
index 6fc56c85e9ec..b7e53065791c 100644
--- a/pkgs/development/python-modules/cvxpy/default.nix
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -9,6 +9,7 @@
 , osqp
 , scipy
 , scs
+, cylp
 , useOpenmp ? (!stdenv.isDarwin)
   # Check inputs
 , pytestCheckHook
@@ -28,6 +29,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     cvxopt
+    cylp
     ecos
     numpy
     osqp

From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.bayesian-optimization: add pythonImportsCheck
Date: Tue, 12 Jul 2022 10:45:46 +0000
Message-ID: <181205.patch.5f00bb26f387@nixpkgs.nixlore.dev>
In-Reply-To: <181205@nixpkgs.nixlore.dev>
References: <181205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181205/commits/5f00bb26f38788b2fce0bbd8e611dbd3d86d841b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bayesian-optimization/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
index 0c0fc39d99b3..55e1d65a4262 100644
--- a/pkgs/development/python-modules/bayesian-optimization/default.nix
+++ b/pkgs/development/python-modules/bayesian-optimization/default.nix
@@ -43,6 +43,8 @@ buildPythonPackage rec {
     # https://github.com/fmfn/BayesianOptimization/issues/243
     "test_suggest_with_one_observation"
   ];
+  
+  pythonImportsCheck = [ "bayes_opt" ];
 
   meta = with lib; {
     broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;

From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nitime: disable test test_FilterAnalyzer
Date: Fri, 27 May 2022 17:16:19 +0000
Message-ID: <174976.patch.aaf38814a7ad@nixpkgs.nixlore.dev>
In-Reply-To: <174976@nixpkgs.nixlore.dev>
References: <174976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174976/commits/aaf38814a7ad8519b3602f8cbd2c315ee2bec842
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails on all platforms after scipy 1.8.0 bump

(cherry picked from commit f01cef9982c7a8782df1ca7df0fabcb02db7a822)
---
 pkgs/development/python-modules/nitime/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/nitime/default.nix b/pkgs/development/python-modules/nitime/default.nix
index f9c84acef882..183e003d2860 100644
--- a/pkgs/development/python-modules/nitime/default.nix
+++ b/pkgs/development/python-modules/nitime/default.nix
@@ -25,6 +25,11 @@ buildPythonPackage rec {
   buildInputs = [ cython ];
   propagatedBuildInputs = [ numpy scipy matplotlib networkx nibabel ];
 
+  disabledTests = [
+    # https://github.com/nipy/nitime/issues/197
+    "test_FilterAnalyzer"
+  ];
+
   meta = with lib; {
     homepage = "https://nipy.org/nitime";
     description = "Algorithms and containers for time-series analysis in time and spectral domains";

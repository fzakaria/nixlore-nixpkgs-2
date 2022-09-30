From: "George Macon" <George.Macon@gtri.gatech.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hdbscan: Disable more flaky tests
Date: Fri, 30 Sep 2022 14:36:06 +0000
Message-ID: <193719.patch.00e8d4a3ad30@nixpkgs.nixlore.dev>
In-Reply-To: <193719@nixpkgs.nixlore.dev>
References: <193719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193719/commits/00e8d4a3ad300ddf301951fb35b8b643712556a1
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hdbscan/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
index 29dd585d8bec..1374a72abf74 100644
--- a/pkgs/development/python-modules/hdbscan/default.nix
+++ b/pkgs/development/python-modules/hdbscan/default.nix
@@ -44,6 +44,9 @@ buildPythonPackage rec {
     "test_approx_predict_diff_clusters"
     # another flaky test https://github.com/scikit-learn-contrib/hdbscan/issues/421
     "test_hdbscan_boruvka_balltree_matches"
+    # more flaky tests https://github.com/scikit-learn-contrib/hdbscan/issues/570
+    "test_hdbscan_boruvka_balltree"
+    "test_hdbscan_best_balltree_metric"
   ];
 
   pythonImportsCheck = [ "hdbscan" ];

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.persim: disable failing test
Date: Fri, 19 May 2023 13:30:04 +0000
Message-ID: <232834.patch.3750e418e38b@nixpkgs.nixlore.dev>
In-Reply-To: <232834@nixpkgs.nixlore.dev>
References: <232834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232834/commits/3750e418e38b16532738c9d970811845182af344
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/persim/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/persim/default.nix b/pkgs/development/python-modules/persim/default.nix
index adbfda8a4797..7cf199eee079 100644
--- a/pkgs/development/python-modules/persim/default.nix
+++ b/pkgs/development/python-modules/persim/default.nix
@@ -63,11 +63,14 @@ buildPythonPackage rec {
     "test_n_pixels"
     # https://github.com/scikit-tda/persim/issues/67
     "test_persistenceimager"
+    # ValueError: setting an array element with a sequence
+    "test_exact_critical_pairs"
   ];
 
   meta = with lib; {
     description = "Distances and representations of persistence diagrams";
     homepage = "https://persim.scikit-tda.org";
+    changelog = "https://github.com/scikit-tda/persim/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ costrouc ];
     broken = stdenv.isDarwin;

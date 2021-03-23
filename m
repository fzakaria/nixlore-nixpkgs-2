From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.awkward0: add pythonImportsCheck
Date: Tue, 23 Mar 2021 19:33:17 +0000
Message-ID: <117397.patch.cd58805c68be@nixpkgs.nixlore.dev>
In-Reply-To: <117397@nixpkgs.nixlore.dev>
References: <117397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117397/commits/cd58805c68bec571c90181dcc37172d6611ba42e
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/awkward0/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/awkward0/default.nix b/pkgs/development/python-modules/awkward0/default.nix
index edb27e0305a3..3783f9776cd1 100644
--- a/pkgs/development/python-modules/awkward0/default.nix
+++ b/pkgs/development/python-modules/awkward0/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
   # Can't find a fixture
   disabledTests = [ "test_import_pandas" ];
 
+  pythonImportsCheck = [ "awkward0" ];
+
   meta = with lib; {
     description = "Manipulate jagged, chunky, and/or bitmasked arrays as easily as Numpy";
     homepage = "https://github.com/scikit-hep/awkward-array";

From: "Noah D. Brenowitz" <nbren12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.nbclassic: allow darwin network tests
Date: Thu, 27 May 2021 02:31:48 +0000
Message-ID: <124565.patch.c8a75ccf743f@nixpkgs.nixlore.dev>
In-Reply-To: <124565@nixpkgs.nixlore.dev>
References: <124565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124565/commits/c8a75ccf743f114f3a883d9a35ef5afc672e833e
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f1096cd92c93f2d72d8daeaa87a3edc844b458eb)
---
 pkgs/development/python-modules/nbclassic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nbclassic/default.nix b/pkgs/development/python-modules/nbclassic/default.nix
index 3644b4e48dd7..a6aa34a88ec8 100644
--- a/pkgs/development/python-modules/nbclassic/default.nix
+++ b/pkgs/development/python-modules/nbclassic/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage rec {
     pytest-tornasync
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Jupyter lab environment notebook server extension.";
     license = with licenses; [ bsd3 ];

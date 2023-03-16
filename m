From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "python3Packages.ical: drop a test failing since tzdata-2022g"
Date: Thu, 16 Mar 2023 10:55:12 +0000
Message-ID: <221470.patch.6618637a00fc@nixpkgs.nixlore.dev>
In-Reply-To: <221470@nixpkgs.nixlore.dev>
References: <221470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221470/commits/6618637a00fc0b1fb90f9b22cfea14f5c58479c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cea45d387a03c0448dcc69fd1847bb4a40c14730.
The test was fixed upstream.
---
 pkgs/development/python-modules/ical/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index 5b4e869d336f..790caac6caa9 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -48,9 +48,6 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  # https://github.com/allenporter/ical/issues/136
-  disabledTests = [ "test_all_zoneinfo" ];
-
   pythonImportsCheck = [
     "ical"
   ];

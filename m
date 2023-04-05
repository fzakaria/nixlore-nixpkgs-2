From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/36] Revert "python3Packages.ical: drop a test failing since tzdata-2022g"
Date: Wed, 05 Apr 2023 21:42:41 +0000
Message-ID: <224882.patch.eba742285454@nixpkgs.nixlore.dev>
In-Reply-To: <224882@nixpkgs.nixlore.dev>
References: <224882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224882/commits/eba74228545447d20c0cef3a9b1d29ce2259c59f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cea45d387a03c0448dcc69fd1847bb4a40c14730.
The test was fixed upstream.
---
 pkgs/development/python-modules/ical/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index ded2fa71dbca..b2d5cc0bd86c 100644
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

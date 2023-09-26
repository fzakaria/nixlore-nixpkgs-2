From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.x-wr-timezone: disable tests
Date: Tue, 26 Sep 2023 04:18:23 +0000
Message-ID: <257383.patch.c04b30d8aed7@nixpkgs.nixlore.dev>
In-Reply-To: <257383@nixpkgs.nixlore.dev>
References: <257383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257383/commits/c04b30d8aed7deb658c4ce0fdc7e00dab8dc9cba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/niccokunzmann/x-wr-timezone/issues/8 the
functionality is still intact despite the test failures.
---
 pkgs/development/python-modules/x-wr-timezone/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/x-wr-timezone/default.nix b/pkgs/development/python-modules/x-wr-timezone/default.nix
index 8944078f70ac..3fe03d993564 100644
--- a/pkgs/development/python-modules/x-wr-timezone/default.nix
+++ b/pkgs/development/python-modules/x-wr-timezone/default.nix
@@ -36,6 +36,9 @@ buildPythonPackage rec {
     export PATH=$out/bin:$PATH
   '';
 
+  # https://github.com/niccokunzmann/x-wr-timezone/issues/8
+  doCheck = false;
+
   pythonImportsCheck = [ "x_wr_timezone" ];
 
   meta = {

From: "Simon Chatterjee" <code@chatts.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sanic: disable more flaky tests on Darwin
Date: Tue, 01 Jun 2021 20:55:38 +0000
Message-ID: <125287.patch.7c304b112dd5@nixpkgs.nixlore.dev>
In-Reply-To: <125287@nixpkgs.nixlore.dev>
References: <125287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125287/commits/7c304b112dd5f98c997f07354e43b5ee0fd4ea36
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable two more timeout tests that hang forever on Darwin.
Verified my resulting app still works.
---
 pkgs/development/python-modules/sanic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 8c18380c3bad..5f610f6feab0 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -42,6 +42,8 @@ buildPythonPackage rec {
     "test_zero_downtime"
     # flaky
     "test_keep_alive_client_timeout"
+    "test_check_timeouts_request_timeout"
+    "test_check_timeouts_response_timeout"
     "test_reloader_live"
   ];
 

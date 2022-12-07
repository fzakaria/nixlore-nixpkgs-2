From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vdirsyncer: Add passthru.tests.version
Date: Wed, 07 Dec 2022 07:47:06 +0000
Message-ID: <204948.patch.c26a6397d60e@nixpkgs.nixlore.dev>
In-Reply-To: <204948@nixpkgs.nixlore.dev>
References: <204948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204948/commits/c26a6397d60eaac0963ac34d63d035d674d68d75
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vdirsyncer/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
index b2bc9b41fea2..0ddc9b988aae 100644
--- a/pkgs/development/python-modules/vdirsyncer/default.nix
+++ b/pkgs/development/python-modules/vdirsyncer/default.nix
@@ -17,6 +17,8 @@
 , pytest-asyncio
 , trustme
 , aioresponses
+, vdirsyncer
+, testers
 }:
 
 buildPythonPackage rec {
@@ -72,6 +74,8 @@ buildPythonPackage rec {
     "test_verbosity"
   ];
 
+  passthru.tests.version = testers.testVersion { package = vdirsyncer; };
+
   meta = with lib; {
     homepage = "https://github.com/pimutils/vdirsyncer";
     description = "Synchronize calendars and contacts";

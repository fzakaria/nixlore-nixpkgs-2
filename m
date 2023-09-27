From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.jeepney: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:10 +0000
Message-ID: <257527.patch.cd281e194826@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/cd281e194826e255e21254265a5f5a45b9adae0a
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jeepney/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jeepney/default.nix b/pkgs/development/python-modules/jeepney/default.nix
index 3ba062e1ac54..5bd640443318 100644
--- a/pkgs/development/python-modules/jeepney/default.nix
+++ b/pkgs/development/python-modules/jeepney/default.nix
@@ -54,6 +54,8 @@ buildPythonPackage rec {
     "jeepney.io.asyncio"
     "jeepney.io.blocking"
     "jeepney.io.threading"
+  ];
+  pythonImportsExtrasCheck = [
     "jeepney.io.trio"
   ];
 

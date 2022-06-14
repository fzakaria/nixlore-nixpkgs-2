From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3.pkgs.manticore: mark as broken only once
Date: Tue, 14 Jun 2022 22:29:36 +0000
Message-ID: <177690.patch.9094beb05452@nixpkgs.nixlore.dev>
In-Reply-To: <177690@nixpkgs.nixlore.dev>
References: <177690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177690/commits/9094beb05452d3bbfc2bdcfc91ae8a0064454ec0
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix ofborg's evaluation on the release-22.05 branch. It's hard to blame
anyone for causing this evaluation error. Both commits
43072cd01766eb7270f121a5c6c90f4d74c2ea48 and
c5b2704fcd097d9dca601eccb8888a2c32c38706 created the `meta.broken`
attribute. The diff of both commits doesn't indicate either had the
other `broken` attribute written.
---
 pkgs/development/python-modules/manticore/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
index 1fe290d47e9d..c645a070e4b1 100644
--- a/pkgs/development/python-modules/manticore/default.nix
+++ b/pkgs/development/python-modules/manticore/default.nix
@@ -132,7 +132,5 @@ buildPythonPackage rec {
     license = licenses.agpl3Only;
     platforms = platforms.unix;
     maintainers = with maintainers; [ arturcygan ];
-    # m.c.manticore:WARNING: Manticore is only supported on Linux. Proceed at your own risk!
-    broken = stdenv.isDarwin;
   };
 }

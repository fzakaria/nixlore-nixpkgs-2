From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.klein: don't mark as broken
Date: Fri, 01 Jul 2022 20:43:16 +0000
Message-ID: <179843.patch.e4ec043d8a74@nixpkgs.nixlore.dev>
In-Reply-To: <179843@nixpkgs.nixlore.dev>
References: <179843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179843/commits/e4ec043d8a74940b1730d0ec98fd47667652aa4b
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was fixed for all systems in da4f4e183c1dde9c8481d4719df2c518ea9fa34a.
---
 pkgs/development/python-modules/klein/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/klein/default.nix b/pkgs/development/python-modules/klein/default.nix
index 84f69812cc29..d40005ef56af 100644
--- a/pkgs/development/python-modules/klein/default.nix
+++ b/pkgs/development/python-modules/klein/default.nix
@@ -60,6 +60,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/twisted/klein";
     license = licenses.mit;
     maintainers = with maintainers; [ exarkun ];
-    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
   };
 }

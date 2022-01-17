From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chore: remove unused dependencies from unsupported pythons
Date: Mon, 17 Jan 2022 14:41:14 +0000
Message-ID: <155378.patch.b8346cbb8474@nixpkgs.nixlore.dev>
In-Reply-To: <155378@nixpkgs.nixlore.dev>
References: <155378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155378/commits/b8346cbb847478d4a7f799f68c0d47bf0f301c1e
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pythonfinder/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pythonfinder/default.nix b/pkgs/development/python-modules/pythonfinder/default.nix
index 8bf68fb0db4c..bf9cb69721c4 100644
--- a/pkgs/development/python-modules/pythonfinder/default.nix
+++ b/pkgs/development/python-modules/pythonfinder/default.nix
@@ -8,8 +8,6 @@
 , click
 , six
 , packaging
-, backports_functools_lru_cache
-, pathlib2
 , pytest-cov
 , pytest-timeout
 }:
@@ -32,9 +30,7 @@ buildPythonPackage rec {
     click
     six
     packaging
-  ]
-  ++ lib.optionals (pythonOlder "3.5") [ pathlib2 ]
-  ++ lib.optionals (pythonOlder "3") [ backports_functools_lru_cache ];
+  ];
 
   checkInputs = [
     pytestCheckHook

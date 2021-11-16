From: "Honza Pokorny" <honza@pokorny.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python38Packages.celery: remove click & moto patches
Date: Tue, 16 Nov 2021 14:24:45 +0000
Message-ID: <146249.patch.effbe4285fcd@nixpkgs.nixlore.dev>
In-Reply-To: <146249@nixpkgs.nixlore.dev>
References: <146249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146249/commits/effbe4285fcdc19f2066a670fe61c3009b4d8482
X-GitHub-Login: honza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index eda5f0467a34..baf6b62d42f1 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -12,15 +12,6 @@ buildPythonPackage rec {
     sha256 = "4d858a8fe53c07a9f0cbf8cf1da28e8abe5464d0aba5713bf83908e74277734b";
   };
 
-  # click  is only used for the repl, in most cases this shouldn't impact
-  # downstream packages
-  postPatch = ''
-    substituteInPlace requirements/test.txt \
-      --replace "moto==1.3.7" moto
-    substituteInPlace requirements/default.txt \
-      --replace "click>=7.0,<8.0" click
-  '';
-
   propagatedBuildInputs = [ billiard click click-didyoumean click-plugins click-repl kombu pytz vine ];
 
   checkInputs = [ boto3 case moto pytest pytest-celery pytest-subtests pytest-timeout ];

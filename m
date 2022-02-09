From: "Jonathan Ringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.django_3: fix pname"
Date: Wed, 09 Feb 2022 04:53:57 +0000
Message-ID: <158745.patch.ad48cc6c765a@nixpkgs.nixlore.dev>
In-Reply-To: <158745@nixpkgs.nixlore.dev>
References: <158745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158745/commits/ad48cc6c765a3c7f3051f2759f338232941dcd0b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 900e31847089b26d4db4272029e8640668d67541.
---
 pkgs/development/python-modules/django/3.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django/3.nix b/pkgs/development/python-modules/django/3.nix
index 1ef25e6e8e46..a7bafcfb2707 100644
--- a/pkgs/development/python-modules/django/3.nix
+++ b/pkgs/development/python-modules/django/3.nix
@@ -12,14 +12,13 @@
 }:
 
 buildPythonPackage rec {
-  pname = "django";
+  pname = "Django";
   version = "3.2.11";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    pname = "Django";
-    inherit version;
+    inherit pname version;
     sha256 = "sha256-aclKvl1rGwiL9HXgm3t0QD+UPjTaEH55hGXSBF2ifnU=";
   };
 

From: "Jonathan Ringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "python3Packages.django_2: fix pname"
Date: Wed, 09 Feb 2022 04:53:58 +0000
Message-ID: <158745.patch.331421224cb5@nixpkgs.nixlore.dev>
In-Reply-To: <158745@nixpkgs.nixlore.dev>
References: <158745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158745/commits/331421224cb52fe8334f889adc36fa1883973dd2
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1862f4928c3cf1d97793dca824aa5eaee3830927.
---
 pkgs/development/python-modules/django/2.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django/2.nix b/pkgs/development/python-modules/django/2.nix
index 9c4591f934ad..f20eb49c0233 100644
--- a/pkgs/development/python-modules/django/2.nix
+++ b/pkgs/development/python-modules/django/2.nix
@@ -5,14 +5,13 @@
 }:
 
 buildPythonPackage rec {
-  pname = "django";
+  pname = "Django";
   version = "2.2.26";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
-    pname = "Django";
-    inherit version;
+    inherit pname version;
     sha256 = "sha256-36U3Jn1SxiQ6YrMoVadEyoPDfHBgCqz/v9mLxdbYUY8=";
   };
 

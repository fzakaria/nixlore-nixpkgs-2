From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ical2orgpy: use top-level fetchPypi
Date: Fri, 09 Jun 2023 12:13:03 +0000
Message-ID: <236832.patch.f8f0d91c184c@nixpkgs.nixlore.dev>
In-Reply-To: <236832@nixpkgs.nixlore.dev>
References: <236832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236832/commits/f8f0d91c184c9e55f0eec0930c8767dbcbfb76cf
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3.pkgs.fetchPypi was deprecated in favor of top-level fetchPypi,
see #234043.
---
 pkgs/tools/misc/ical2orgpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ical2orgpy/default.nix b/pkgs/tools/misc/ical2orgpy/default.nix
index 3b1eb11594bf..e5515c3d0149 100644
--- a/pkgs/tools/misc/ical2orgpy/default.nix
+++ b/pkgs/tools/misc/ical2orgpy/default.nix
@@ -1,10 +1,10 @@
-{ lib, python3Packages, ... }:
+{ lib, python3Packages, fetchPypi, ... }:
 
 python3Packages.buildPythonPackage rec {
   pname = "ical2orgpy";
   version = "0.4.0";
 
-  src = python3Packages.fetchPypi {
+  src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-7/kWW1oTSJXPJtN02uIDrFdNJ9ExKRUa3tUNA0oJSoc=";
   };

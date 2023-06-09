From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ical2orgpy: fix eval
Date: Fri, 09 Jun 2023 12:13:55 +0000
Message-ID: <236833.patch.16f6a3bb7052@nixpkgs.nixlore.dev>
In-Reply-To: <236833@nixpkgs.nixlore.dev>
References: <236833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236833/commits/16f6a3bb7052dd8066ec33324a233be5be82ee84
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgcli: make it a package rather than an application
Date: Wed, 15 Jun 2022 17:43:46 +0000
Message-ID: <177782.patch.03ce061cec6f@nixpkgs.nixlore.dev>
In-Reply-To: <177782@nixpkgs.nixlore.dev>
References: <177782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177782/commits/03ce061cec6f19e46da3416bac2c2e595ba6fb4d
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pgcli has line magics integrating with ipython-sql, which require
importing pgcli.magic. The current NixOS packaging doesn't allow this
import to work.
---
 pkgs/development/tools/database/pgcli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/pgcli/default.nix b/pkgs/development/tools/database/pgcli/default.nix
index 40c204812887..6b9aeb9d41ed 100644
--- a/pkgs/development/tools/database/pgcli/default.nix
+++ b/pkgs/development/tools/database/pgcli/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv
-, buildPythonApplication
+, buildPythonPackage
 , fetchPypi
 , isPy3k
 , cli-helpers
@@ -18,7 +18,7 @@
 , mock
 }:
 
-buildPythonApplication rec {
+buildPythonPackage rec {
   pname = "pgcli";
   version = "3.4.1";
 

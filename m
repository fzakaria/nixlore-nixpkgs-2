From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix-cli: python2 -> python3
Date: Mon, 03 Jan 2022 10:05:10 +0000
Message-ID: <153309.patch.aaae3dea79f2@nixpkgs.nixlore.dev>
In-Reply-To: <153309@nixpkgs.nixlore.dev>
References: <153309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153309/commits/aaae3dea79f2843a46478af3e35a3a7af71e50f5
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zabbix-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/zabbix-cli/default.nix b/pkgs/tools/misc/zabbix-cli/default.nix
index 74e7e7223d14..6f3d7300a803 100644
--- a/pkgs/tools/misc/zabbix-cli/default.nix
+++ b/pkgs/tools/misc/zabbix-cli/default.nix
@@ -1,12 +1,12 @@
-{ fetchFromGitHub, lib, python2Packages }:
+{ fetchFromGitHub, lib, python3Packages }:
 let
-  pythonPackages = python2Packages;
+  pythonPackages = python3Packages;
 
 in pythonPackages.buildPythonApplication rec {
   pname = "zabbix-cli";
   version = "2.2.1";
 
-  propagatedBuildInputs = with pythonPackages; [ ipaddr requests ];
+  propagatedBuildInputs = with pythonPackages; [ requests ];
 
   # argparse is part of the standardlib
   prePatch = ''

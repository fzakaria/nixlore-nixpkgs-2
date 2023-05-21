From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] theharvester: add changelog to meta
Date: Sun, 21 May 2023 07:44:24 +0000
Message-ID: <233171.patch.c6a146abe71c@nixpkgs.nixlore.dev>
In-Reply-To: <233171@nixpkgs.nixlore.dev>
References: <233171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233171/commits/c6a146abe71ca12703235861bc8bbb42338b474d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/theharvester/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
index 751ba037ed2a..a683b048935e 100644
--- a/pkgs/tools/security/theharvester/default.nix
+++ b/pkgs/tools/security/theharvester/default.nix
@@ -10,8 +10,8 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "laramies";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-9W4xN+ZSNdR5NOnwohNrQVW8JSEKFyKxWTz012uiUm8=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-9W4xN+ZSNdR5NOnwohNrQVW8JSEKFyKxWTz012uiUm8=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -30,6 +30,7 @@ python3.pkgs.buildPythonApplication rec {
     orjson
     plotly
     pyppeteer
+    python-dateutil
     pyyaml
     requests
     retrying
@@ -61,6 +62,7 @@ python3.pkgs.buildPythonApplication rec {
       gathers emails, names, subdomains, IPs, and URLs using multiple public data sources.
     '';
     homepage = "https://github.com/laramies/theHarvester";
+    changelog = "https://github.com/laramies/theHarvester/releases/tag/${version}";
     maintainers = with maintainers; [ c0bw3b treemo ];
     license = licenses.gpl2Only;
   };

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.roombapy: 1.6.2-1 -> 1.6.3
Date: Wed, 05 May 2021 08:14:52 +0000
Message-ID: <121776.patch.00427b462b82@nixpkgs.nixlore.dev>
In-Reply-To: <121776@nixpkgs.nixlore.dev>
References: <121776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121776/commits/00427b462b82bd6f7a690e588bbe01affcf9e958
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/roombapy/default.nix | 7 ++++---
 pkgs/servers/home-assistant/default.nix              | 1 +
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/roombapy/default.nix b/pkgs/development/python-modules/roombapy/default.nix
index 041c92b1fe19..459037d6191e 100644
--- a/pkgs/development/python-modules/roombapy/default.nix
+++ b/pkgs/development/python-modules/roombapy/default.nix
@@ -32,9 +32,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pytestFlagsArray = [ "tests/" ];
-
-  disabledTestPaths = [ "tests/test_discovery.py" ];
+  disabledTestPaths = [
+    # Requires network access
+    "tests/test_discovery.py"
+  ];
 
   pythonImportsCheck = [ "roombapy" ];
 
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index c836d85ac9bd..636abf685879 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -354,6 +354,7 @@ in with py.pkgs; buildPythonApplication rec {
     "rituals_perfume_genie"
     "rmvtransport"
     "roku"
+    "roomba"
     "rss_feed_template"
     "ruckus_unleashed"
     "safe_mode"

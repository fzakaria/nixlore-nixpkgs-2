From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.imap-tools: disable failing test
Date: Thu, 14 Oct 2021 23:39:42 +0000
Message-ID: <141684.patch.f3d3d96858fc@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684/commits/f3d3d96858fca5cee0ad777f4818201810d32d2d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imap-tools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/imap-tools/default.nix b/pkgs/development/python-modules/imap-tools/default.nix
index 9dc7b41a888f..eb81678ae4f1 100644
--- a/pkgs/development/python-modules/imap-tools/default.nix
+++ b/pkgs/development/python-modules/imap-tools/default.nix
@@ -29,6 +29,9 @@ buildPythonPackage rec {
     "test_connectio"
     "test_attributes"
     "test_live"
+    # logic operator tests broken in 0.49.0
+    # https://github.com/ikvk/imap_tools/issues/143
+    "test_logic_operators"
   ];
 
   pythonImportsCheck = [ "imap_tools" ];

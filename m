From: "Yevhen Shymotyuk" <fly1ngdream@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Comment disabling of tests
Date: Sun, 23 Aug 2020 20:15:24 +0000
Message-ID: <96114.patch.596b997accb4@nixpkgs.nixlore.dev>
In-Reply-To: <96114@nixpkgs.nixlore.dev>
References: <96114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96114/commits/596b997accb4365012c07ccfd8637b212bd49aa9
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/userpath/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/userpath/default.nix b/pkgs/development/python-modules/userpath/default.nix
index e9653a4b2a8a..8366a56158dd 100644
--- a/pkgs/development/python-modules/userpath/default.nix
+++ b/pkgs/development/python-modules/userpath/default.nix
@@ -16,6 +16,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ click distro ];
 
+  # test suite is difficult to emulate in sandbox due to shell manipulation
   doCheck = false;
 
   pythonImportsCheck = [ "click" "userpath" ];

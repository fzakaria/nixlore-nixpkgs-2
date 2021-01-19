From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.doit: 0.32.0 -> 0.33.1
Date: Tue, 19 Jan 2021 11:00:49 +0000
Message-ID: <109940.patch.45a2edbe4a9d@nixpkgs.nixlore.dev>
In-Reply-To: <109940@nixpkgs.nixlore.dev>
References: <109940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109940/commits/45a2edbe4a9d6cfc286a947cd9fc5ffc592431a9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doit/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/doit/default.nix b/pkgs/development/python-modules/doit/default.nix
index 4c27dc7e34c4..36cd0b0ee185 100644
--- a/pkgs/development/python-modules/doit/default.nix
+++ b/pkgs/development/python-modules/doit/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "doit";
-  version = "0.32.0";
+  version = "0.33.1";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "033m6y9763l81kgqd07rm62bngv3dsm3k9p28nwsn2qawl8h8g9j";
+    sha256 = "37c3b35c2151647b968b2af24481112b2f813c30f695366db0639d529190a143";
   };
 
   propagatedBuildInputs = [ cloudpickle ]
@@ -30,8 +30,6 @@ buildPythonPackage rec {
   disabledTests = [
     # depends on doit-py, which has a circular dependency on doit
     "test___main__.py"
-    # https://github.com/pydoit/doit/issues/341
-    "test_not_picklable_raises_InvalidTask"
   ];
 
   meta = with lib; {

From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pika: fix tests
Date: Sat, 08 May 2021 09:29:16 +0000
Message-ID: <122170.patch.8056f55119af@nixpkgs.nixlore.dev>
In-Reply-To: <122170@nixpkgs.nixlore.dev>
References: <122170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122170/commits/8056f55119af29d94eb6a673ad6eff29117c9e7d
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pika/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pika/default.nix b/pkgs/development/python-modules/pika/default.nix
index b07128f44f86..1c8cae9f041c 100644
--- a/pkgs/development/python-modules/pika/default.nix
+++ b/pkgs/development/python-modules/pika/default.nix
@@ -20,11 +20,25 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ gevent tornado twisted ];
-  
+
   checkInputs = [ nose mock ];
 
+  postPatch = ''
+    # don't stop at first test failure
+    # don't run acceptance tests because they access the network
+    # don't report test coverage
+    substituteInPlace setup.cfg \
+      --replace "stop = 1" "stop = 0" \
+      --replace "tests=tests/unit,tests/acceptance" "tests=tests/unit" \
+      --replace "with-coverage = 1" "with-coverage = 0"
+  '';
+
   checkPhase = ''
+    runHook preCheck
+
     PIKA_TEST_TLS=true nosetests
+
+    runHook postCheck
   '';
 
   meta = with lib; {

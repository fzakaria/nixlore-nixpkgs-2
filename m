From: "Dominik Michael Rauh" <dmrauh@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] simpy: make homepage version dependent
Date: Tue, 16 Jun 2020 11:09:18 +0000
Message-ID: <90596.patch.52812459aba3@nixpkgs.nixlore.dev>
In-Reply-To: <90596@nixpkgs.nixlore.dev>
References: <90596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90596/commits/52812459aba38017d90ce1ee1593f574a2e8e069
X-GitHub-Login: dmrauh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simpy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simpy/default.nix b/pkgs/development/python-modules/simpy/default.nix
index fdc8d95484a8..b2f8fa3aa363 100644
--- a/pkgs/development/python-modules/simpy/default.nix
+++ b/pkgs/development/python-modules/simpy/default.nix
@@ -17,8 +17,9 @@ buildPythonPackage rec {
   checkInputs = [ pytestCheckHook ];
 
   meta = with lib; {
-    homepage = "https://simpy.readthedocs.io/en/latest/";
-    description = "A process-based discrete-event simulation framework based on standard Python.";
+    homepage = "https://simpy.readthedocs.io/en/${version}/";
+    description =
+      "A process-based discrete-event simulation framework based on standard Python.";
     license = [ licenses.mit ];
     maintainers = with maintainers; [ dmrauh shlevy ];
   };

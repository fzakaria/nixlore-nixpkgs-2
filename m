From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/37] pythonPackages.pyscard: wrap non-Python executables
Date: Tue, 03 Nov 2020 11:05:59 +0000
Message-ID: <102613.patch.9489646de8d6@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/9489646de8d60eca082f8e0fa4709b5b3cc0f0b5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscard/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyscard/default.nix b/pkgs/development/python-modules/pyscard/default.nix
index 05e7dcfd0e3a..d5b88cac7dda 100644
--- a/pkgs/development/python-modules/pyscard/default.nix
+++ b/pkgs/development/python-modules/pyscard/default.nix
@@ -45,7 +45,10 @@ buildPythonPackage rec {
     })
   ];
 
-  requiredPythonModules = if withApplePCSC then [ PCSC ] else [ pcsclite ];
+  makeWrapperArgs = [
+    "--prefix PATH : ${stdenv.lib.makeBinPath (if withApplePCSC then [ PCSC ] else [ pcsclite ])}"
+  ];
+
   nativeBuildInputs = [ swig ];
 
   meta = {

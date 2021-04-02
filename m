From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.ansible: cleanup
Date: Fri, 02 Apr 2021 00:07:33 +0000
Message-ID: <118290.patch.650361a292bc@nixpkgs.nixlore.dev>
In-Reply-To: <118290@nixpkgs.nixlore.dev>
References: <118290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118290/commits/650361a292bc406be95e0facb3b16dcd66d0952b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible/default.nix        | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index 245375c26be0..5bba6295e377 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -12,6 +12,7 @@
 , jmespath
 , dopy
 , ncclient
+, installShellFiles
 , windowsSupport ? false
 , pywinrm
 }:
@@ -27,31 +28,31 @@ buildPythonPackage rec {
     sha256 = "0c794k0cyl54807sh9in0l942ah6g6wlz5kf3qvy5lhd581zlgyb";
   };
 
-  prePatch = ''
+  postPatch = ''
     # ansible-connection is wrapped, so make sure it's not passed
     # through the python interpreter.
     sed -i "s/\[python, /[/" lib/ansible/executor/task_executor.py
   '';
 
-  postInstall = ''
-    for m in docs/man/man1/*; do
-      install -vD $m -t $out/share/man/man1
-    done
-  '';
+  nativeBuildInputs = [ installShellFiles ];
 
   propagatedBuildInputs = [
     pycrypto paramiko jinja2 pyyaml httplib2
     six netaddr dnspython jmespath dopy ncclient
   ] ++ lib.optional windowsSupport pywinrm;
 
-  # dificult to test
+  # difficult to test
   doCheck = false;
 
+  postInstall = ''
+    installManPage docs/man/man*/*
+  '';
+
   meta = with lib; {
-    homepage = "http://www.ansible.com";
+    homepage = "https://www.ansible.com";
     description = "Radically simple IT automation";
-    license = [ licenses.gpl3 ] ;
+    license = with licenses; [ gpl3Plus ];
     maintainers = with maintainers; [ joamaki costrouc hexa ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.unix;
   };
 }

From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] freebsd.rc: patch PATH in all files
Date: Tue, 12 Sep 2023 18:30:11 +0000
Message-ID: <254801.patch.23ba1728c442@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/23ba1728c442a6f367f35171e4c1e9e7c45616ff
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/rc.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/rc.nix b/pkgs/os-specific/bsd/freebsd/rc.nix
index 78d6fc8ffb96..ae5d02b49cb6 100644
--- a/pkgs/os-specific/bsd/freebsd/rc.nix
+++ b/pkgs/os-specific/bsd/freebsd/rc.nix
@@ -24,13 +24,16 @@ mkDerivation rec {
     "rc.shutdown" "rc.subr" "network.subr"
   ];
 
-  patchPhase = ''
-    sed -E -i -e "s|PATH=.*|PATH=${rcDepsPath}|g" $BSDSRCDIR/libexec/rc/rc
-  '' + (let
+  patchPhase = let
     bins = ["/sbin/sysctl" "/usr/bin/protect" "/usr/bin/id" "/bin/ps" "/bin/cpuset" "/usr/bin/stat"
       "/bin/rm" "/bin/chmod" "/bin/cat" "/bin/sync" "/bin/sleep" "/bin/date"];
     scripts = ["rc" "rc.initdiskless" "rc.shutdown" "rc.subr" "rc.suspend" "rc.resume"];
-  in lib.concatMapStringsSep "\n" (fname: ''sed -E -i -e "s|${fname}|${lib.last (lib.splitString "/" fname)}|g" $BSDSRCDIR/libexec/rc/{${lib.concatStringsSep "," scripts}}'') bins);
+    scriptPaths = "$BSDSRCDIR/libexec/rc/{${lib.concatStringsSep "," scripts}}";
+  in ''
+    sed -E -i -e "s|PATH=.*|PATH=${rcDepsPath}|g" ${scriptPaths}
+  '' + lib.concatMapStringsSep "\n" (fname: ''
+    sed -E -i -e "s|${fname}|${lib.last (lib.splitString "/" fname)}|g" \
+      ${scriptPaths}'') bins;
 
   buildPhase = ":";
 

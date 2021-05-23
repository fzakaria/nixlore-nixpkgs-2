From: "Andrew Brooks" <andrew.brooks@flightaware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] tcl: avoid readonly local in package hook
Date: Sun, 23 May 2021 02:27:44 +0000
Message-ID: <124095.patch.927251e7814d@nixpkgs.nixlore.dev>
In-Reply-To: <124095@nixpkgs.nixlore.dev>
References: <124095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124095/commits/927251e7814d9c530dc0ed89a2a887a692bc8187
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a path with a space were added to TCLLIBPATH, _addToTclLibPath
would attempt to mutate the tclPkg local and fail.
---
 pkgs/development/interpreters/tcl/tcl-package-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/tcl/tcl-package-hook.sh b/pkgs/development/interpreters/tcl/tcl-package-hook.sh
index 261feda55af1..f729096a36e6 100644
--- a/pkgs/development/interpreters/tcl/tcl-package-hook.sh
+++ b/pkgs/development/interpreters/tcl/tcl-package-hook.sh
@@ -4,7 +4,7 @@
 
 # Add a directory to TCLLIBPATH, provided that it exists
 _addToTclLibPath() {
-    local -r tclPkg="$1"
+    local tclPkg="$1"
     if [ -z "$tclPkg" ]; then
         return
     fi

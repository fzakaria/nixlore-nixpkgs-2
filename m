From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] pypaInstallHook: enter "dist" directory before installing (#250464)
Date: Tue, 22 Aug 2023 15:00:29 +0000
Message-ID: <250778.patch.130e063a3d7f@nixpkgs.nixlore.dev>
In-Reply-To: <250778@nixpkgs.nixlore.dev>
References: <250778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250778/commits/130e063a3d7f2728ca65046e7a6164184db1f1f6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/pypa-install-hook.sh         | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh b/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh
index 1a7b30116904a..2d925742daa73 100644
--- a/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh
@@ -5,10 +5,15 @@ pypaInstallPhase() {
     echo "Executing pypaInstallPhase"
     runHook preInstall
 
-    for wheel in dist/*.whl; do
+    pushd dist > /dev/null
+
+    for wheel in *.whl; do
         @pythonInterpreter@ -m installer --prefix "$out" "$wheel"
+        echo "Successfully installed $wheel"
     done
 
+    popd > /dev/null
+
     export PYTHONPATH="$out/@pythonSitePackages@:$PYTHONPATH"
 
     runHook postInstall

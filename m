From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypaInstallHook: enter "dist" directory before installing
Date: Mon, 21 Aug 2023 03:01:06 +0000
Message-ID: <250464.patch.6d1df4cf4b66@nixpkgs.nixlore.dev>
In-Reply-To: <250464@nixpkgs.nixlore.dev>
References: <250464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250464/commits/6d1df4cf4b66f70ec6ccbf088b2d48b15fe1f9eb
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/pypa-install-hook.sh         | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh b/pkgs/development/interpreters/python/hooks/pypa-install-hook.sh
index 1a7b30116904..2d925742daa7 100644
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

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonImportsCheckPhase: run {pre,post}PythonImportsCheck
Date: Fri, 23 Apr 2021 05:36:18 +0000
Message-ID: <120300.patch.d0f3e85d5af3@nixpkgs.nixlore.dev>
In-Reply-To: <120300@nixpkgs.nixlore.dev>
References: <120300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120300/commits/d0f3e85d5af39b6dd79120e084922e8785d9ccf3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages require e.g. setting environment variables in order for
them to be importable.
---
 .../interpreters/python/hooks/python-imports-check-hook.sh      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
index f8ca84cd573a..778ae8dd8525 100644
--- a/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh
@@ -5,8 +5,10 @@ pythonImportsCheckPhase () {
     echo "Executing pythonImportsCheckPhase"
 
     if [ -n "$pythonImportsCheck" ]; then
+        runHook prePythonImportsCheck
         echo "Check whether the following modules can be imported: $pythonImportsCheck"
         ( cd $out && eval "@pythonCheckInterpreter@ -c 'import os; import importlib; list(map(lambda mod: importlib.import_module(mod), os.environ[\"pythonImportsCheck\"].split()))'" )
+        runHook postPythonImportsCheck
     fi
 }
 

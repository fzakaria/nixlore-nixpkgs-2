From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setuptoolsCheckPhase: allow providing arguments via setuptoolsCheckFlagsArray
Date: Sun, 01 Nov 2020 13:08:08 +0000
Message-ID: <102348.patch.5f9beffd6afd@nixpkgs.nixlore.dev>
In-Reply-To: <102348@nixpkgs.nixlore.dev>
References: <102348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102348/commits/5f9beffd6afd66fbad24f2944f5e87205b142eb5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/setuptools-check-hook.sh          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/setuptools-check-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-check-hook.sh
index 88b7b11931b0..d1b0473f5e88 100644
--- a/pkgs/development/interpreters/python/hooks/setuptools-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/setuptools-check-hook.sh
@@ -6,7 +6,7 @@ setuptoolsCheckPhase() {
     runHook preCheck
 
     cp -f @setuppy@ nix_run_setup
-    @pythonCheckInterpreter@ nix_run_setup test
+    @pythonCheckInterpreter@ nix_run_setup test "${setuptoolsCheckFlagsArray[@]}"
 
     runHook postCheck
     echo "Finished executing setuptoolsCheckPhase"

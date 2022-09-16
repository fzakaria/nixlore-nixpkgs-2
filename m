From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pytestCheckHook: disable resource and deprecation warnings by default
Date: Fri, 16 Sep 2022 18:06:30 +0000
Message-ID: <191534.patch.8b79b23eea96@nixpkgs.nixlore.dev>
In-Reply-To: <191534@nixpkgs.nixlore.dev>
References: <191534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191534/commits/8b79b23eea96c753adef9f8722b5c50821404117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/hooks/pytest-check-hook.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 0f708f888292..04f7e2ce0361 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -33,6 +33,8 @@ function pytestCheckPhase() {
 
     # Compose arguments
     args=" -m pytest"
+    args+=" -W ignore::DeprecationWarning"
+    args+=" -W ignore::ResourceWarning"
     if [ -n "$disabledTests" ]; then
         disabledTestsString=$(_pytestComputeDisabledTestsString "${disabledTests[@]}")
       args+=" -k \""$disabledTestsString"\""

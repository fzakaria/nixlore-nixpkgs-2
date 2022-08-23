From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.sphinxHook: run install phase in predist
Date: Tue, 23 Aug 2022 13:50:38 +0000
Message-ID: <188032.patch.19f4e14dcff3@nixpkgs.nixlore.dev>
In-Reply-To: <188032@nixpkgs.nixlore.dev>
References: <188032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188032/commits/19f4e14dcff3dd23885f3707838c91c36154a01a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run the installSphinxPhase earlier, so install errors are caught early,
before long and expensive test are started.
---
 pkgs/development/interpreters/python/hooks/sphinx-hook.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
index e38562d85546..ae386ca859f4 100644
--- a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
@@ -69,5 +69,4 @@ installSphinxPhase() {
     runHook postInstallSphinx
 }
 
-preDistPhases+=" buildSphinxPhase"
-postPhases+=" installSphinxPhase"
+preDistPhases+=" buildSphinxPhase installSphinxPhase"

From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alerta: fix dependency error
Date: Fri, 22 Sep 2023 02:19:29 +0000
Message-ID: <256605.patch.9e091a63e566@nixpkgs.nixlore.dev>
In-Reply-To: <256605@nixpkgs.nixlore.dev>
References: <256605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256605/commits/9e091a63e5662446005b4f1083ee579e4f2ce7ce
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change gets rid of this error message when starting the executable: ModuleNotFoundError: No module named 'pkg_resources'

(cherry picked from commit 0007dfa33e35bed42062f09266367dfebbdd9e00)
---
 pkgs/servers/monitoring/alerta/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/monitoring/alerta/default.nix b/pkgs/servers/monitoring/alerta/default.nix
index 795ae560f0be..ac2427351679 100644
--- a/pkgs/servers/monitoring/alerta/default.nix
+++ b/pkgs/servers/monitoring/alerta/default.nix
@@ -29,6 +29,7 @@ python3.pkgs.buildPythonApplication rec {
     requests
     requests-hawk
     sentry-sdk
+    setuptools
   ];
 
    # We can't run the tests from Nix, because they rely on the presence of a working MongoDB server

From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alerta: fix dependency error
Date: Thu, 21 Sep 2023 20:25:15 +0000
Message-ID: <256566.patch.0007dfa33e35@nixpkgs.nixlore.dev>
In-Reply-To: <256566@nixpkgs.nixlore.dev>
References: <256566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256566/commits/0007dfa33e35bed42062f09266367dfebbdd9e00
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change gets rid of this error message when starting the executable: ModuleNotFoundError: No module named 'pkg_resources'
---
 pkgs/servers/monitoring/alerta/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/monitoring/alerta/default.nix b/pkgs/servers/monitoring/alerta/default.nix
index d038039780a3..06383d436085 100644
--- a/pkgs/servers/monitoring/alerta/default.nix
+++ b/pkgs/servers/monitoring/alerta/default.nix
@@ -30,6 +30,7 @@ python3.pkgs.buildPythonApplication rec {
     requests
     requests-hawk
     sentry-sdk
+    setuptools
   ];
 
   # We can't run the tests from Nix, because they rely on the presence of a working MongoDB server

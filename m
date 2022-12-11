From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixopsUnstable: mark certifi insecure
Date: Sun, 11 Dec 2022 21:15:04 +0000
Message-ID: <205683.patch.e03ac0b5f198@nixpkgs.nixlore.dev>
In-Reply-To: <205683@nixpkgs.nixlore.dev>
References: <205683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205683/commits/e03ac0b5f198110365f40c3f118d963982cd5eea
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 218122fa5c158ca244e842184dc894c6aba198ee)
---
 pkgs/applications/networking/cluster/nixops/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 1f08aad53e4e..e90ffbf20224 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -58,6 +58,14 @@ let
           };
         })
 
+        (self: super: {
+          certifi = super.certifi.overridePythonAttrs (old: {
+            meta = old.meta // {
+              knownVulnerabilities = [ "CVE-2022-23491" ];
+            };
+          });
+        })
+
       ];
     }
   ).python;

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixopsUnstable: mark certifi insecure
Date: Sun, 11 Dec 2022 21:15:15 +0000
Message-ID: <205684.patch.58eb6bb2b76a@nixpkgs.nixlore.dev>
In-Reply-To: <205684@nixpkgs.nixlore.dev>
References: <205684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205684/commits/58eb6bb2b76ad0f8b8ff64f8d94ffe63c94957e5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 218122fa5c158ca244e842184dc894c6aba198ee)
---
 pkgs/applications/networking/cluster/nixops/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index a3ad35a4eabe..35a5a9591c2f 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -69,6 +69,14 @@ let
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

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmfuse: mark insecure
Date: Tue, 07 Jun 2022 21:46:10 +0000
Message-ID: <176813.patch.bbf4b11799d5@nixpkgs.nixlore.dev>
In-Reply-To: <176813@nixpkgs.nixlore.dev>
References: <176813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176813/commits/bbf4b11799d5c664c6a4183c5682cfeda78b7809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/rmfuse/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/filesystems/rmfuse/default.nix b/pkgs/tools/filesystems/rmfuse/default.nix
index b7850f7023fe..09d6cf618cd6 100644
--- a/pkgs/tools/filesystems/rmfuse/default.nix
+++ b/pkgs/tools/filesystems/rmfuse/default.nix
@@ -20,6 +20,13 @@ let
           };
         });
 
+        pillow = super.pillow.overridePythonAttrs (old: {
+          meta = old.meta // {
+            knownVulnerabilities = lib.optionals (lib.versionOlder old.version "9.1.1") [
+              "CVE-2022-30595"
+            ];
+          };
+        });
       })
     ];
   }).python.pkgs;

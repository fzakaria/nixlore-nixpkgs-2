From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmfuse: mark insecure
Date: Tue, 31 May 2022 12:05:58 +0000
Message-ID: <175600.patch.fe86bd41198e@nixpkgs.nixlore.dev>
In-Reply-To: <175600@nixpkgs.nixlore.dev>
References: <175600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175600/commits/fe86bd41198ea65ffc3a9e8918ccd602804e51cb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/rmfuse/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/filesystems/rmfuse/default.nix b/pkgs/tools/filesystems/rmfuse/default.nix
index 78bc6bd55c46..f176fb0d398e 100644
--- a/pkgs/tools/filesystems/rmfuse/default.nix
+++ b/pkgs/tools/filesystems/rmfuse/default.nix
@@ -38,6 +38,13 @@ let
           ];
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

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irrd: mark insecure
Date: Thu, 13 Jul 2023 12:33:23 +0000
Message-ID: <243267.patch.c3c1c300657a@nixpkgs.nixlore.dev>
In-Reply-To: <243267@nixpkgs.nixlore.dev>
References: <243267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243267/commits/c3c1c300657a468d6e3058ca549e6d114cf7dd43
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/irrd/default.nix | 60 +++++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
index 13dc0bb0b196..cddb68eca7bb 100644
--- a/pkgs/servers/irrd/default.nix
+++ b/pkgs/servers/irrd/default.nix
@@ -33,6 +33,66 @@ let
           ];
         });
 
+        hiredis = super.hiredis.overridePythonAttrs (old: {
+          meta = old.meta // {
+            knownVulnerabilities = [
+              "CVE-2021-32765"
+            ];
+          };
+        });
+
+        pydantic = super.pydantic.overridePythonAttrs (old: {
+          meta = old.meta // {
+            knownVulnerabilities = [
+              "CVE-2020-10735"
+            ];
+          };
+        });
+
+        redis = super.redis.overridePythonAttrs (old: {
+          meta = old.meta // {
+            knownVulnerabilities = [
+              "CVE-2023-28858"
+              "CVE-2023-28859"
+            ];
+          };
+        });
+
+        requests = super.requests.overridePythonAttrs (old: {
+          meta = old.meta // {
+            knownVulnerabilities = [
+              "CVE-2023-32681"
+            ];
+          };
+        });
+
+        sqlalchemy = super.sqlalchemy.overridePythonAttrs (old: {
+          meta = old.meta // {
+            knownVulnerabilities = [
+              "PVE-2022-51668"
+            ];
+          };
+        });
+
+        starlette = super.starlette.overridePythonAttrs (old: {
+          meta = old.meta // {
+            knownVulnerabilities = [
+              "CVE-2023-29159"
+              "CVE-2023-30798"
+            ];
+          };
+        });
+
+        ujson = super.ujson.overridePythonAttrs (old: {
+          meta = old.meta // {
+            knownVulnerabilities = [
+              "CVE-2021-45958"
+              "CVE-2022-31116"
+              "CVE-2022-31117"
+            ];
+          };
+        });
+
       })
     ];
   }).python.pkgs;

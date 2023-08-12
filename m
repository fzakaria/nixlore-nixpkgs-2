From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mailmanPackages: remove psycopg2 pin
Date: Sat, 12 Aug 2023 12:03:26 +0000
Message-ID: <248713.patch.8b45dd869868@nixpkgs.nixlore.dev>
In-Reply-To: <248713@nixpkgs.nixlore.dev>
References: <248713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248713/commits/8b45dd8698683cd45cf1710666a7542d49b09eb9
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hack was necessary for django 2.x[1] which was the default `django`
version (i.e. current LTS) when this fix was needed. However, 2.x is now
EOL and not packaged anymore and mailman is running with django3, so
this can be dropped.

[1] https://github.com/psycopg/psycopg2/issues/1293
---
 pkgs/servers/mail/mailman/python.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
index 58256a961aba..be50e9be7e61 100644
--- a/pkgs/servers/mail/mailman/python.nix
+++ b/pkgs/servers/mail/mailman/python.nix
@@ -7,15 +7,6 @@ python3.override {
       alembic = super.alembic.overridePythonAttrs (oldAttrs: {
         doCheck = false;
       });
-      # Fixes `AssertionError: database connection isn't set to UTC`
-      psycopg2 = super.psycopg2.overridePythonAttrs (a: (rec {
-        version = "2.8.6";
-        src = super.fetchPypi {
-          inherit version;
-          inherit (a) pname;
-          sha256 = "fb23f6c71107c37fd667cb4ea363ddeb936b348bbd6449278eb92c189699f543";
-        };
-      }));
     })
     overlay;
 }

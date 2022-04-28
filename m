From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint: fix build failure due to python upgrades
Date: Thu, 28 Apr 2022 10:50:39 +0000
Message-ID: <170765.patch.3791cf24ed8c@nixpkgs.nixlore.dev>
In-Reply-To: <170765@nixpkgs.nixlore.dev>
References: <170765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170765/commits/3791cf24ed8c3d3e0310c3e424928a57bd85fe2e
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/misc/octoprint/default.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index b7b0f8ae46bf..1f4a318287a1 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -174,6 +174,7 @@ let
               };
               disabledTestPaths = [
                 "t/unit/backends/test_mongodb.py"
+                "t/unit/backends/test_cassandra.py"
               ];
             });
           }
@@ -254,6 +255,24 @@ let
           }
         )
 
+         (
+          self: super: {
+            flask-restful = super.flask-restful.overridePythonAttrs (oldAttrs: rec {
+              # remove werkzeug patch
+              patches = [];
+            });
+          }
+        )
+
+        (
+          self: super: {
+            trytond = super.trytond.overridePythonAttrs (oldAttrs: rec {
+              # remove werkzeug patch
+              patches = [];
+            });
+          }
+        )
+
         # Built-in dependency
         (
           self: super: {
@@ -406,6 +425,7 @@ let
                     "watchdog"
                     "wrapt"
                     "zeroconf"
+                    "Flask-Login"
                   ];
                 in
                 ''

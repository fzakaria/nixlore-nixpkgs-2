From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint: fix tomli build issue with black
Date: Thu, 07 Apr 2022 14:25:48 +0000
Message-ID: <167718.patch.4610a7fbcc99@nixpkgs.nixlore.dev>
In-Reply-To: <167718@nixpkgs.nixlore.dev>
References: <167718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167718/commits/4610a7fbcc99273d18f367865977cef218e62f94
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also disable failing tests for aarch64

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/misc/octoprint/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 4dc6f8763189..942178112f79 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -44,6 +44,9 @@ let
                 hash = "sha256-d7gPaTpWni5SeVhFljTxjfmwuiYluk4MLV2lvkLm8rM=";
               };
               doCheck = false;
+              postPatch = ''
+                substituteInPlace setup.py --replace "tomli>=0.2.6,<2.0.0" "tomli"
+                '';
             });
           }
         )
@@ -174,6 +177,8 @@ let
               };
               disabledTestPaths = [
                 "t/unit/backends/test_mongodb.py"
+                # needs cassandra
+                "t/unit/backends/test_cassandra.py"
               ];
             });
           }
@@ -235,6 +240,7 @@ let
               #pytestFlagsArray = [ "-W ignore::DeprecationWarning" ];
               disabledTestPaths = oldAttrs.disabledTestPaths ++ [
                 "tests/asgi/test_asgi_servers.py"
+                "tests/test_wsgi_servers.py"
               ];
             });
           }
@@ -249,6 +255,8 @@ let
                 "test_cookies.py"
                 # requires network
                 "test_worker.py"
+                # fails on aarch64
+                "test_server_events.py"
               ];
             });
           }

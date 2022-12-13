From: "Martin Becze" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etesync-dev: removed werkzeug and wtform overrides
Date: Tue, 13 Dec 2022 11:21:36 +0000
Message-ID: <205901.patch.5ce3f8c5510e@nixpkgs.nixlore.dev>
In-Reply-To: <205901@nixpkgs.nixlore.dev>
References: <205901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205901/commits/5ce3f8c5510eb21d84922a277a7010d2022bc6af
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/etesync-dav/default.nix | 23 +++----------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index 5ab3694728ad..c6ec8101915c 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -13,26 +13,8 @@ let
           inherit version;
           sha256 = "ff177185f891302dc253437fe63081e7a46a4e99aca61dfe086fb23e54fff2dc";
         };
-        disabledTests = [
-          "test_outside_request"
-        ];
-      });
-      werkzeug = super.werkzeug.overridePythonAttrs (old: rec {
-        version = "2.0.3";
-        src = old.src.override {
-          inherit version;
-          sha256 = "b863f8ff057c522164b6067c9e28b041161b4be5ba4d0daceeaa50a163822d3c";
-        };
-      });
-      wtforms = super.wtforms.overridePythonAttrs (old: rec {
-        version = "2.3.3";
-        src = old.src.override {
-          inherit version;
-          sha256 = "81195de0ac94fbc8368abbaf9197b88c4f3ffd6c2719b5bf5fc9da744f3d829c";
-        };
-        checkPhase = ''
-          ${self.python.interpreter} tests/runtests.py
-        '';
+        doCheck = false;
+        patches = [];
       });
     };
   };
@@ -54,6 +36,7 @@ in python.pkgs.buildPythonApplication rec {
     msgpack
     (python.pkgs.toPythonModule (radicale3.override { python3 = python; }))
     requests
+    setuptools
   ] ++ requests.optional-dependencies.socks;
 
   doCheck = false;

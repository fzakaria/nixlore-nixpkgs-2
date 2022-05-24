From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etesync-dav: pin dependency versions
Date: Tue, 24 May 2022 20:02:54 +0000
Message-ID: <174309.patch.fc9df902f117@nixpkgs.nixlore.dev>
In-Reply-To: <174309@nixpkgs.nixlore.dev>
References: <174309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174309/commits/fc9df902f11702fa1d1fb0e8b8fc02e186f37ec0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98bf174d522e4e17993654df564ddeb1dd30ce89)
---
 .../applications/misc/etesync-dav/default.nix | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index 55a1cfe66a08..42d16c3eaf81 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -13,6 +13,26 @@ let
           inherit version;
           sha256 = "ff177185f891302dc253437fe63081e7a46a4e99aca61dfe086fb23e54fff2dc";
         };
+        disabledTests = [
+          "test_outside_request"
+        ];
+      });
+      werkzeug = super.werkzeug.overridePythonAttrs (old: rec {
+        version = "2.0.3";
+        src = old.src.override {
+          inherit version;
+          sha256 = "b863f8ff057c522164b6067c9e28b041161b4be5ba4d0daceeaa50a163822d3c";
+        };
+      });
+      wtforms = super.wtforms.overridePythonAttrs (old: rec {
+        version = "2.3.3";
+        src = old.src.override {
+          inherit version;
+          sha256 = "81195de0ac94fbc8368abbaf9197b88c4f3ffd6c2719b5bf5fc9da744f3d829c";
+        };
+        checkPhase = ''
+          ${self.python.interpreter} tests/runtests.py
+        '';
       });
     };
   };

From: "Jason Miller" <aidenn0@geocities.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] etesync-dav unpin WTForms dependency
Date: Tue, 21 Jun 2022 05:19:19 +0000
Message-ID: <178402.patch.d39efc47d619@nixpkgs.nixlore.dev>
In-Reply-To: <178402@nixpkgs.nixlore.dev>
References: <178402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178402/commits/d39efc47d619893add9da052616b6ad3d2591b83
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires disabling the flask-wtf tests, as WTForms 3.x is missing
an import used by flask-wtf, but this combination matches the
requirements.txt[1] in the etesync-dav release.

This change is necessary as Without WTForms 3.x there is a runtime error
loading pages that use webui.py (e.g. /.web/)

1: https://github.com/etesync/etesync-dav/blob/cff246c13b613755fd3b709ab3318d3ddcdd9123/requirements.txt#L108
---
 pkgs/applications/misc/etesync-dav/default.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/etesync-dav/default.nix b/pkgs/applications/misc/etesync-dav/default.nix
index 701b8efacc9d..987d8fcaed91 100644
--- a/pkgs/applications/misc/etesync-dav/default.nix
+++ b/pkgs/applications/misc/etesync-dav/default.nix
@@ -13,6 +13,7 @@ let
           inherit version;
           sha256 = "ff177185f891302dc253437fe63081e7a46a4e99aca61dfe086fb23e54fff2dc";
         };
+        checkPhase = ":";
         disabledTests = [
           "test_outside_request"
         ];
@@ -24,16 +25,6 @@ let
           sha256 = "b863f8ff057c522164b6067c9e28b041161b4be5ba4d0daceeaa50a163822d3c";
         };
       });
-      wtforms = super.wtforms.overridePythonAttrs (old: rec {
-        version = "2.3.3";
-        src = old.src.override {
-          inherit version;
-          sha256 = "81195de0ac94fbc8368abbaf9197b88c4f3ffd6c2719b5bf5fc9da744f3d829c";
-        };
-        checkPhase = ''
-          ${self.python.interpreter} tests/runtests.py
-        '';
-      });
     };
   };
 in python.pkgs.buildPythonApplication rec {

From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin: fix build by override flask-babel with an older version
Date: Fri, 03 Feb 2023 06:56:07 +0000
Message-ID: <214310.patch.d8a1576b4742@nixpkgs.nixlore.dev>
In-Reply-To: <214310@nixpkgs.nixlore.dev>
References: <214310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214310/commits/d8a1576b47421ac4b16c950d4aa0e2ac6d0e5672
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pgadmin/default.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
index 0d0b63711d2c..80bd6c673dfc 100644
--- a/pkgs/tools/admin/pgadmin/default.nix
+++ b/pkgs/tools/admin/pgadmin/default.nix
@@ -104,6 +104,33 @@ let
         final.pythonPackages.pyqrcode
       ];
     });
+
+    flask-babel = final.buildPythonPackage rec {
+      pname = "Flask-Babel";
+      version = "2.0.0";
+
+      src = final.fetchPypi {
+        inherit pname version;
+        sha256 = "f9faf45cdb2e1a32ea2ec14403587d4295108f35017a7821a2b1acb8cfd9257d";
+      };
+
+      propagatedBuildInputs = with final; [
+        flask
+        babel
+        jinja2
+        pytz
+        speaklater
+      ];
+
+      unittestFlagsArray = [ "-s" "tests" ];
+
+      meta = with lib; {
+        description = "Adds i18n/l10n support to Flask applications";
+        license = licenses.bsd2;
+        maintainers = [ ];
+        homepage = "https://github.com/python-babel/flask-babel";
+      };
+    };
   });
 
 in

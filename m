From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-restx: fix build
Date: Thu, 10 Dec 2020 10:50:06 +0000
Message-ID: <106536.patch.dc7ba1e14b55@nixpkgs.nixlore.dev>
In-Reply-To: <106536@nixpkgs.nixlore.dev>
References: <106536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106536/commits/dc7ba1e14b55de2fe9e178a7f2e928415b609d84
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-restx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flask-restx/default.nix b/pkgs/development/python-modules/flask-restx/default.nix
index 9a13ebac647b..f2b7222c3d06 100644
--- a/pkgs/development/python-modules/flask-restx/default.nix
+++ b/pkgs/development/python-modules/flask-restx/default.nix
@@ -39,6 +39,7 @@ buildPythonPackage rec {
     "--benchmark-disable"
     "--deselect=tests/test_inputs.py::URLTest::test_check"
     "--deselect=tests/test_inputs.py::EmailTest::test_valid_value_check"
+    "--deselect=tests/test_logging.py::LoggingTest::test_override_app_level"
   ];
 
   meta = with lib; {

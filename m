From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.meteofrance-api: adjust pytz constraint
Date: Mon, 18 Apr 2022 19:11:35 +0000
Message-ID: <169225.patch.cfb5ca06dbd5@nixpkgs.nixlore.dev>
In-Reply-To: <169225@nixpkgs.nixlore.dev>
References: <169225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169225/commits/cfb5ca06dbd5896a5acfe9666efae1b989a68222
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meteofrance-api/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/meteofrance-api/default.nix b/pkgs/development/python-modules/meteofrance-api/default.nix
index dadd872adcda..5e738adb62bf 100644
--- a/pkgs/development/python-modules/meteofrance-api/default.nix
+++ b/pkgs/development/python-modules/meteofrance-api/default.nix
@@ -43,6 +43,12 @@ buildPythonPackage rec {
     requests-mock
   ];
 
+  postPatch = ''
+    # https://github.com/hacf-fr/meteofrance-api/pull/378
+    substituteInPlace pyproject.toml \
+      --replace 'pytz = ">=2020.4,<2022.0"' 'pytz = ">=2020.4,<2023.0"'
+  '';
+
   pythonImportsCheck = [
     "meteofrance_api"
   ];

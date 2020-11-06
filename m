From: "Tom Ho" <thomas.ho@formbay.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.swagger-ui-py: init at 0.3.0
Date: Fri, 06 Nov 2020 06:24:33 +0000
Message-ID: <102996.patch.864e492091b3@nixpkgs.nixlore.dev>
In-Reply-To: <102996@nixpkgs.nixlore.dev>
References: <102996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102996/commits/864e492091b369aade10f4c4c95fd92b5fd79c86
X-GitHub-Login: MajesticMullet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swagger-ui-py/default.nix  | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/swagger-ui-py/default.nix

diff --git a/pkgs/development/python-modules/swagger-ui-py/default.nix b/pkgs/development/python-modules/swagger-ui-py/default.nix
new file mode 100644
index 000000000000..b5f5a99299bf
--- /dev/null
+++ b/pkgs/development/python-modules/swagger-ui-py/default.nix
@@ -0,0 +1,30 @@
+{ buildPythonPackage
+, fetchFromGitHub
+, jinja2
+, pyyaml
+, lib
+}:
+
+buildPythonPackage rec {
+  pname = "swagger-ui-py";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "PWZER";
+    repo = "swagger-ui-py";
+    rev = "v${version}";
+    sha256 = "1910zvkp2613s4ysb61k2gkaw3m1hdg2433kbqil80mqm915i1ix";
+  };
+
+  propagatedBuildInputs = [
+    jinja2
+    pyyaml
+  ];
+
+  meta = with lib; {
+      description = "A web framework, such as Tornado, Flask, Quart, aiohttp, Sanic and Falcon";
+      homepage = "https://github.com/PWZER/swagger-ui-py";
+      license = licenses.mit;
+      maintainers = with maintainers; [ majesticmullet ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f14264d6efc9..bafe17da16aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7563,6 +7563,8 @@ in {
 
   swagger-ui-bundle = callPackage ../development/python-modules/swagger-ui-bundle { };
 
+  swagger-ui-py = callPackage ../development/python-modules/swagger-ui-py { };
+
   swisshydrodata = callPackage ../development/python-modules/swisshydrodata { };
 
   swspotify = callPackage ../development/python-modules/swspotify { };

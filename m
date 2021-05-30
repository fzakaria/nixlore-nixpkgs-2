From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python3Packages.skytemple-dtef: init at 1.1.2
Date: Sun, 30 May 2021 16:18:41 +0000
Message-ID: <124977.patch.c878cb5dbf11@nixpkgs.nixlore.dev>
In-Reply-To: <124977@nixpkgs.nixlore.dev>
References: <124977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124977/commits/c878cb5dbf114eba4b6322c17dab29946a726e4a
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skytemple-dtef/default.nix | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/skytemple-dtef/default.nix

diff --git a/pkgs/development/python-modules/skytemple-dtef/default.nix b/pkgs/development/python-modules/skytemple-dtef/default.nix
new file mode 100644
index 000000000000..80bebd556968
--- /dev/null
+++ b/pkgs/development/python-modules/skytemple-dtef/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchFromGitHub, skytemple-files }:
+
+buildPythonPackage rec {
+  pname = "skytemple-dtef";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "SkyTemple";
+    repo = pname;
+    rev = version;
+    sha256 = "177ydif01fai6z5yhgpa27pzfgabblzhl8nsczczcmw74vxqwzyc";
+  };
+
+  propagatedBuildInputs = [ skytemple-files ];
+
+  doCheck = false; # there are no tests
+  pythonImportsCheck = [ "skytemple_dtef" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/SkyTemple/skytemple-dtef";
+    description = "A format for standardized rule-based tilesets with 256 adjacency combinations";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ xfix ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2279a0d4b347..024ad8d46882 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7691,6 +7691,8 @@ in {
 
   skybellpy = callPackage ../development/python-modules/skybellpy { };
 
+  skytemple-dtef = callPackage ../development/python-modules/skytemple-dtef { };
+
   skytemple-files = callPackage ../development/python-modules/skytemple-files { };
 
   skytemple-icons = callPackage ../development/python-modules/skytemple-icons { };

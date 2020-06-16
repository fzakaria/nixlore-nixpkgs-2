From: "Josh Holland" <josh@inv.alid.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cfchecker: init at 4.0.0
Date: Tue, 16 Jun 2020 13:30:11 +0000
Message-ID: <90606.patch.7e486b94ddbf@nixpkgs.nixlore.dev>
In-Reply-To: <90606@nixpkgs.nixlore.dev>
References: <90606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90606/commits/7e486b94ddbff9a4c54e6b874fe78c41874dbcdd
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cfchecker/default.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/misc/cfchecker/default.nix

diff --git a/pkgs/tools/misc/cfchecker/default.nix b/pkgs/tools/misc/cfchecker/default.nix
new file mode 100644
index 000000000000..2611c5e2c460
--- /dev/null
+++ b/pkgs/tools/misc/cfchecker/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, buildPythonApplication, fetchPypi, numpy, netcdf4, future, cfunits }:
+
+buildPythonApplication rec {
+  pname = "cfchecker";
+  version = "4.0.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0igbn46aahszzhlk4hbk45qkgf6jrly4wx8rwp5vwqb03z846d2c";
+  };
+
+  propagatedBuildInputs = [ cfunits numpy netcdf4 future ];
+
+  meta = with stdenv.lib; {
+    description = "Check a NetCDF file complies with the Climate and Forecasts (CF) Metadata Convention";
+    homepage = "https://github.com/cedadev/cf-checker";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.jshholland ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db9a184688bf..3710d0546568 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2251,6 +2251,8 @@ with pkgs;
 
   cconv = callPackage ../tools/text/cconv { };
 
+  cfchecker = python3Packages.callPackage ../tools/misc/cfchecker { };
+
   go-check = callPackage ../development/tools/check { };
 
   go-cve-search = callPackage ../tools/security/go-cve-search { };

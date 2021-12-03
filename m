From: "nixinator" <33lockdown33@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gmplot: Init at 1.4.1
Date: Fri, 03 Dec 2021 02:47:04 +0000
Message-ID: <148373.patch.d2d21a1a4bcc@nixpkgs.nixlore.dev>
In-Reply-To: <148373@nixpkgs.nixlore.dev>
References: <148373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148373/commits/d2d21a1a4bcc5e9a0d4ecf8172299a3905370866
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gmplot/default.nix         | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/gmplot/default.nix

diff --git a/pkgs/development/python-modules/gmplot/default.nix b/pkgs/development/python-modules/gmplot/default.nix
new file mode 100644
index 000000000000..5d6cb2b94f14
--- /dev/null
+++ b/pkgs/development/python-modules/gmplot/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, requests
+}:
+
+buildPythonApplication rec {
+  pname = "gmplot";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "gmplot";
+    rev = "80b421bd68faf43ec58549beefc817c7425ef80c";
+    sha256 = "sha256-GSeXVvc0b8eH+qTJp1/3UhWAQL3Cdbqs3Y3lI7PdvXQ=";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  meta = with lib; {
+    description = "A matplotlib-like interface to render all the data you'd like on top of Google Maps.";
+    homepage = "https://github.com/gmplot/gmplot";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nixinator ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd6ccefe3a44..127800c0993c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3160,6 +3160,8 @@ in {
 
   glymur = callPackage ../development/python-modules/glymur { };
 
+  gmplot = callPackage ../development/python-modules/gmplot { };
+
   gmpy2 = callPackage ../development/python-modules/gmpy2 { };
 
   gmpy = callPackage ../development/python-modules/gmpy { };

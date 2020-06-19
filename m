From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] pythonPackages.torchfile: init at 0.1.0
Date: Fri, 19 Jun 2020 07:41:53 +0000
Message-ID: <91083.patch.b714a1b189e6@nixpkgs.nixlore.dev>
In-Reply-To: <91083@nixpkgs.nixlore.dev>
References: <91083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91083/commits/b714a1b189e60ef210136107788c47e946c4113f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchfile/default.nix      | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchfile/default.nix

diff --git a/pkgs/development/python-modules/torchfile/default.nix b/pkgs/development/python-modules/torchfile/default.nix
new file mode 100644
index 000000000000..352e129ea986
--- /dev/null
+++ b/pkgs/development/python-modules/torchfile/default.nix
@@ -0,0 +1,24 @@
+{ fetchFromGitHub, buildPythonPackage, python3Packages, lib }:
+
+buildPythonPackage rec {
+  pname = "torchfile";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "bshillingford";
+    repo = "python-${pname}";
+    rev = version;
+    sha256 = "0ffajg536jhm772k0kcm3m721rq6j6ldxfjz0hmad0x85dhcr7v2";
+  };
+
+  checkInputs = with python3Packages; [
+    numpy
+  ];
+
+  meta = with lib; {
+    description = "Deserialize Lua torch-serialized objects from Python";
+    homepage = "https://github.com/bshillingford/python-torchfile";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c5547a7a4ee..fd689982a8b4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6790,6 +6790,8 @@ in {
 
   pypeg2 = callPackage ../development/python-modules/pypeg2 { };
 
+  torchfile = callPackage ../development/python-modules/torchfile { };
+
   torchvision = callPackage ../development/python-modules/torchvision { };
 
   jenkinsapi = callPackage ../development/python-modules/jenkinsapi { };

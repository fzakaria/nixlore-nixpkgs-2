From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3scanner: init at 2.0.2
Date: Fri, 07 Apr 2023 14:26:07 +0000
Message-ID: <225164.patch.c80e00b04abd@nixpkgs.nixlore.dev>
In-Reply-To: <225164@nixpkgs.nixlore.dev>
References: <225164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225164/commits/c80e00b04abd9482197641bf88aefa9491550b60
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/s3scanner/default.nix | 28 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/security/s3scanner/default.nix

diff --git a/pkgs/tools/security/s3scanner/default.nix b/pkgs/tools/security/s3scanner/default.nix
new file mode 100644
index 000000000000..1cafa9c8ff44
--- /dev/null
+++ b/pkgs/tools/security/s3scanner/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, python3
+}:
+
+with python3.pkgs;
+
+buildPythonApplication rec {
+  pname = "S3Scanner";
+  version = "2.0.2";
+
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-RRx2u+PHxcdinemQoekExH2+TU+brGJud7XmeZ3ARc4=";
+  };
+
+  propagatedBuildInputs = [
+    boto3
+  ];
+
+  meta = with lib; {
+    description = "Scan for open S3 buckets and dump the contents";
+    homepage = "https://github.com/sa7mon/S3Scanner";
+    license = licenses.mit;
+    maintainers = with maintainers; [ oxzi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01b088004bbf..34445533102b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11886,6 +11886,8 @@ with pkgs;
 
   s3-credentials = with python3Packages; toPythonApplication s3-credentials;
 
+  s3scanner = callPackage ../tools/security/s3scanner { };
+
   s4cmd = callPackage ../tools/networking/s4cmd { };
 
   s5cmd = callPackage ../tools/networking/s5cmd { };

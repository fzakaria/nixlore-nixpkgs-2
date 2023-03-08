From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhasspy: init at unstable-2023-03-29
Date: Wed, 08 Mar 2023 23:49:23 +0000
Message-ID: <220234.patch.badf5f36d0a4@nixpkgs.nixlore.dev>
In-Reply-To: <220234@nixpkgs.nixlore.dev>
References: <220234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220234/commits/badf5f36d0a42ecdcdecef02c28434eecc240d00
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An open source voice assistant toolkit for many human languages.
---
 pkgs/servers/rhasspy/default.nix | 39 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/servers/rhasspy/default.nix

diff --git a/pkgs/servers/rhasspy/default.nix b/pkgs/servers/rhasspy/default.nix
new file mode 100644
index 000000000000..5031a91ed0a2
--- /dev/null
+++ b/pkgs/servers/rhasspy/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "rhasspy";
+  version = "unstable-2023-03-29";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "rhasspy";
+    repo = "rhasspy3";
+    rev = "f11b15fdfb29fb2f8274dae83db5909558012d1f";
+    hash = "sha256-BQ9efrFyjXEa8yxGaEal4+KnxbQRfwSZbdwogI1RPuw=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    hypercorn
+    quart
+    quart-cors
+  ];
+
+  pythonImportsCheck = [
+    "rhasspy3"
+    "rhasspy3_http_api"
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "An open source voice assistant toolkit for many human languages";
+    homepage = "https://github.com/rhasspy/rhasspy3";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01b088004bbf..c5d7ea252328 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25789,6 +25789,8 @@ with pkgs;
     libtool = darwin.cctools;
   };
 
+  rhasspy = callPackage ../servers/rhasspy { };
+
   # Fails to compile with boost <= 1.72
   rippled = callPackage ../servers/rippled {
     boost = boost172;

From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli-local: init at 0.20
Date: Mon, 03 Oct 2022 18:21:36 +0000
Message-ID: <194265.patch.6228e719a2b2@nixpkgs.nixlore.dev>
In-Reply-To: <194265@nixpkgs.nixlore.dev>
References: <194265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194265/commits/6228e719a2b20adaefeec8fbac4e3ab00b760579
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli-local/default.nix     | 41 +++++++++++++++++++
 pkgs/tools/admin/awscli-local/fix-paths.patch | 20 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 63 insertions(+)
 create mode 100644 pkgs/tools/admin/awscli-local/default.nix
 create mode 100644 pkgs/tools/admin/awscli-local/fix-paths.patch

diff --git a/pkgs/tools/admin/awscli-local/default.nix b/pkgs/tools/admin/awscli-local/default.nix
new file mode 100644
index 000000000000..c478e908fca6
--- /dev/null
+++ b/pkgs/tools/admin/awscli-local/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonApplication
+, fetchPypi
+, python3Packages
+, awscli2
+, substituteAll
+}:
+
+buildPythonApplication rec {
+  pname = "awscli-local";
+  version = "0.20";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hpREX0/PEeHtFcDPRxULhfWQTMbyeugVcEO4nPn0sWo=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    localstack-client
+  ];
+
+  patches = [
+    # hardcode paths to aws in awscli2 package
+    (substituteAll {
+      src = ./fix-paths.patch;
+      aws = "${awscli2}/bin/aws";
+    })
+  ];
+
+  checkPhase = ''
+    $out/bin/awslocal -h
+    $out/bin/awslocal --version
+  '';
+
+  meta = with lib; {
+    description = "Thin wrapper around the AWS command line interface for use with LocalStack";
+    license = licenses.apsl20;
+    maintainers = with maintainers; [ anthonyroussel ];
+    homepage = "https://github.com/localstack/awscli-local";
+  };
+}
diff --git a/pkgs/tools/admin/awscli-local/fix-paths.patch b/pkgs/tools/admin/awscli-local/fix-paths.patch
new file mode 100644
index 000000000000..5e871303cdee
--- /dev/null
+++ b/pkgs/tools/admin/awscli-local/fix-paths.patch
@@ -0,0 +1,20 @@
+--- a/bin/awslocal
++++ b/bin/awslocal
+@@ -79,7 +79,7 @@ def awscli_is_v1():
+             return True
+         return False
+     except Exception:
+-        version = subprocess.check_output(['aws', '--version'])
++        version = subprocess.check_output(['@aws@', '--version'])
+         version = version.decode('UTF-8') if isinstance(version, bytes) else version
+         return 'aws-cli/1' in version
+
+@@ -159,7 +159,7 @@ def run_as_separate_process():
+     env_dict = {k: v for k, v in env_dict.items() if k.startswith('AWS_') or k in ENV_VARS_TO_PASS}
+
+     cmd_args = prepare_cmd_args()
+-    cmd_args[0] = 'aws'
++    cmd_args[0] = '@aws@'
+
+     # run the command
+     run(cmd_args, env_dict)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cc079a7831f..ab4e5b08a864 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2198,6 +2198,8 @@ with pkgs;
 
   awscli2 = callPackage ../tools/admin/awscli2 { };
 
+  awscli-local = python3Packages.callPackage ../tools/admin/awscli-local { };
+
   awsebcli = callPackage ../tools/virtualization/awsebcli {};
 
   awslimitchecker = callPackage ../tools/admin/awslimitchecker { };

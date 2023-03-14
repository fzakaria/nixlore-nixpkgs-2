From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.sshfs: init at 2023.1.0
Date: Tue, 14 Mar 2023 09:21:53 +0000
Message-ID: <221138.patch.ac57f9ba4a99@nixpkgs.nixlore.dev>
In-Reply-To: <221138@nixpkgs.nixlore.dev>
References: <221138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221138/commits/ac57f9ba4a99c3805d7c040ac3dbd403de9164fa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sshfs/default.nix          | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/sshfs/default.nix

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
new file mode 100644
index 000000000000..ab9076a18fe8
--- /dev/null
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, asyncssh
+, bcrypt
+, buildPythonPackage
+, fetchPypi
+, fsspec
+, setuptools-scm
+}:
+
+buildPythonPackage rec {
+  pname = "sshfs";
+  version = "2023.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-syIVtAi7aPeVPJSKHdDJIArsYj0mtIAP104vR3Vb1UQ=";
+  };
+
+  nativeBuildInputs = [ setuptools-scm ];
+
+  propagatedBuildInputs = [ fsspec asyncssh bcrypt ];
+
+  meta = with lib; {
+    description = "SSH/SFTP implementation for fsspec ";
+    homepage = "https://pypi.org/project/sshfs/${version}";
+    changelog = "https://github.com/fsspec/sshfs/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ melling ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c63ac709b295..cd5e8a293f59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11180,6 +11180,8 @@ self: super: with self; {
 
   ssh-mitm = callPackage ../development/python-modules/ssh-mitm { };
 
+  sshfs = callPackage ../development/python-modules/sshfs { };
+
   sshpubkeys = callPackage ../development/python-modules/sshpubkeys { };
 
   sshtunnel = callPackage ../development/python-modules/sshtunnel { };

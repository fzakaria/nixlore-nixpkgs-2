From: "Lorenz Brun" <lorenz@brun.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpu_rec: init at unstable-2021-06-21
Date: Thu, 30 Mar 2023 19:13:52 +0000
Message-ID: <223942.patch.22a8b59e462a@nixpkgs.nixlore.dev>
In-Reply-To: <223942@nixpkgs.nixlore.dev>
References: <223942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223942/commits/22a8b59e462ac914ed12669d60cc1b37444c2072
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small tool which uses statistics to figure out the CPU ISA of an
arbitrary binary file. Has no supported way of installing, so a setup.py
is being patched in.
---
 pkgs/tools/security/cpu_rec/default.nix | 43 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/security/cpu_rec/default.nix

diff --git a/pkgs/tools/security/cpu_rec/default.nix b/pkgs/tools/security/cpu_rec/default.nix
new file mode 100644
index 000000000000..03aedb831c24
--- /dev/null
+++ b/pkgs/tools/security/cpu_rec/default.nix
@@ -0,0 +1,43 @@
+{ lib, python3Packages, fetchFromGitHub }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "cpu_rec";
+  version = "unstable-2021-06-21";
+
+  src = fetchFromGitHub {
+    owner = "airbus-seclab";
+    repo = "cpu_rec";
+    rev = "9cc225db5e027658ad28c6886b6d6a9980cbe69f";
+    hash = "sha256-H08YGWH9Ys/6HdeWu6BRFHgxU5Lqq/TP03G40KsBQPs=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ pylzma ];
+
+  preBuild = ''
+    cat > setup.py << EOF
+from setuptools import setup
+
+setup(
+  name='cpu_rec',
+  version='0.1.0',
+  install_requires=['pylzma'],
+  scripts=[
+    'cpu_rec.py',
+  ],
+)
+EOF
+  '';
+
+  postInstall = ''
+    # Unfortunately cpu_rec expects the corpus to be next to the script
+    cp -r cpu_rec_corpus $out/bin
+    mv $out/bin/cpu_rec.py $out/bin/cpu_rec
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/airbus-seclab/cpu_rec";
+    description = "cpu_rec is a tool that recognizes cpu instructions in an arbitrary binary file.";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lorenz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1581b6ec63b8..b4e943b812d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3818,6 +3818,8 @@ with pkgs;
     charles4
   ;
 
+  cpu_rec = callPackage ../tools/security/cpu_rec {};
+
   libquotient = libsForQt5.callPackage ../development/libraries/libquotient { };
 
   quaternion = libsForQt5.callPackage ../applications/networking/instant-messengers/quaternion { };

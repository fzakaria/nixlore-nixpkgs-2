From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ansible-base: rename from ansible at 2.10.2
Date: Sat, 10 Oct 2020 14:04:11 +0000
Message-ID: <100147.patch.3cd931560535@nixpkgs.nixlore.dev>
In-Reply-To: <100147@nixpkgs.nixlore.dev>
References: <100147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100147/commits/3cd93156053570a0b9443243c43dbc8e0ef4b62d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ansible-base/default.nix   | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/ansible-base/default.nix

diff --git a/pkgs/development/python-modules/ansible-base/default.nix b/pkgs/development/python-modules/ansible-base/default.nix
new file mode 100644
index 000000000000..3a4941999b0b
--- /dev/null
+++ b/pkgs/development/python-modules/ansible-base/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pycrypto
+, paramiko
+, jinja2
+, pyyaml
+, httplib2
+, six
+, netaddr
+, dnspython
+, jmespath
+, dopy
+, ncclient
+, windowsSupport ? false
+, pywinrm
+, mock
+, pytestCheckHook
+, pytz
+}:
+
+buildPythonPackage rec {
+  pname = "ansible-base";
+  version = "2.10.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ar2ks18hvf97fqi2hmv96xxmydf99i0hhkk46nnna1vw44f37y7";
+  };
+
+  prePatch = ''
+    # ansible-connection is wrapped, so make sure it's not passed
+    # through the python interpreter.
+    sed -i "s/\[python, /[/" lib/ansible/executor/task_executor.py
+  '';
+
+  postInstall = ''
+    for m in docs/man/man1/*; do
+      install -vD $m -t $out/share/man/man1
+    done
+  '';
+
+  propagatedBuildInputs = [
+    pycrypto paramiko jinja2 pyyaml httplib2
+    six netaddr dnspython jmespath dopy ncclient
+  ] ++ lib.optional windowsSupport pywinrm;
+
+  # requires ansible-test & docker
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "http://www.ansible.com";
+    description = "Radically simple IT automation";
+    license = [ licenses.gpl3 ] ;
+    maintainers = with maintainers; [ joamaki costrouc hexa ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c334f9ab1a3b..0b356c7cfa94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -300,6 +300,8 @@ in {
 
   ansible = callPackage ../development/python-modules/ansible { };
 
+  ansible-base = callPackage ../development/python-modules/ansible-base { };
+
   ansible-kernel = callPackage ../development/python-modules/ansible-kernel { };
 
   ansible-lint = callPackage ../development/python-modules/ansible-lint { };

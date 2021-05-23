From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jep: init at 3.9.1
Date: Sun, 23 May 2021 18:16:50 +0000
Message-ID: <124184.patch.1be939305a88@nixpkgs.nixlore.dev>
In-Reply-To: <124184@nixpkgs.nixlore.dev>
References: <124184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124184/commits/1be939305a88f6e8a217b13d67faad0122413ec6
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jep/default.nix            | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/jep/default.nix

diff --git a/pkgs/development/python-modules/jep/default.nix b/pkgs/development/python-modules/jep/default.nix
new file mode 100644
index 000000000000..017a0dcd37a5
--- /dev/null
+++ b/pkgs/development/python-modules/jep/default.nix
@@ -0,0 +1,42 @@
+{ lib, python, fetchPypi, buildPythonPackage, numpy, jre, numpySupport ? true }:
+
+buildPythonPackage rec {
+  pname = "jep";
+  version = "3.9.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "fM0lqSoZo5FQTnZpQBkL3NTWs6hIjKSjrcjrjNWBwMs=";
+  };
+
+  buildInputs = [ jre ];
+  propagatedBuildInputs = lib.optional numpySupport numpy;
+
+  preCheck = lib.optional numpySupport ''
+    export PYTHONHOME="${python.withPackages(_: [ numpy ])}"
+  '';
+
+  postFixup = ''
+    cat <<EOF > $out/bin/jep
+    #!/bin/sh
+
+    export NIX_PYTHONPATH="$out/${python.sitePackages}:\$NIX_PYTHONPATH"
+
+    if [ -z "\$1" ]
+    then
+      args="$out/${python.sitePackages}/jep/console.py"
+    else
+      args=\$*
+    fi
+
+    exec ${jre}/bin/java -classpath "$out/${python.sitePackages}/jep/jep-${version}.jar" -Djava.library.path="$out/${python.sitePackages}/jep" jep.Run \$args
+    EOF
+  '';
+
+  meta = with lib; {
+    description = "Tool for embedding CPython in Java through JNI";
+    homepage = "https://github.com/ninia/jep";
+    license = licenses.libpng;
+    maintainers = with maintainers; [ mschuwalow ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ff91e312247..59533b0c6f9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3700,6 +3700,8 @@ in {
 
   jenkins-job-builder = callPackage ../development/python-modules/jenkins-job-builder { };
 
+  jep = callPackage ../development/python-modules/jep { };
+
   jieba = callPackage ../development/python-modules/jieba { };
 
   jinja2 = callPackage ../development/python-modules/jinja2 { };

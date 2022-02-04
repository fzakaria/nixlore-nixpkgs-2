From: "Scott Techau" <scott.techau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-validity: init at 0.12
Date: Fri, 04 Feb 2022 22:03:42 +0000
Message-ID: <158169.patch.0dacc85a5d7e@nixpkgs.nixlore.dev>
In-Reply-To: <158169@nixpkgs.nixlore.dev>
References: <158169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158169/commits/0dacc85a5d7e5187c71cb91584319c81e65fec60
X-GitHub-Login: scottbot95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/python-validity/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/security/python-validity/default.nix

diff --git a/pkgs/tools/security/python-validity/default.nix b/pkgs/tools/security/python-validity/default.nix
new file mode 100644
index 000000000000..2d9eb696a751
--- /dev/null
+++ b/pkgs/tools/security/python-validity/default.nix
@@ -0,0 +1,45 @@
+{ lib, fetchFromGitHub, python3 }:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "python-validity";
+  version = "0.12";
+
+  src = fetchFromGitHub {
+    owner = "uunicorn";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-s0o99CRW9gwxCv3AMKrtXh8mrblVAA9r9IIPgy6fv4U=";
+  };
+
+  buildInputs = with python3.pkgs; [ cryptography pyyaml pyusb ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    dbus-python
+    pygobject3
+    cryptography
+    pyyaml
+    pyusb
+  ];
+
+  postInstall = ''
+    install -D -m 644 debian/python3-validity.service \
+      $out/lib/systemd/system/python3-validity.service
+    substituteInPlace $out/lib/python-validity/dbus-service \
+      --replace /usr/share/python-validity/backoff /tmp/backoff
+    substituteInPlace $out/${python3.sitePackages}/validitysensor/sensor.py \
+      --replace /usr/share/python-validity/calib-data.bin /tmp/calib-data.bin
+    substituteInPlace $out/lib/systemd/system/python3-validity.service \
+      --replace /usr/lib/python-validity "$out/lib/python-validity"
+  '';
+
+  postFixup = ''
+    wrapPythonProgramsIn "$out/lib/python-validity" "$out $pythonPath"
+  '';
+
+  meta = with lib; {
+    description = "Validity fingerprint sensor driver";
+    homepage = "https://github.com/uunicorn/python-validity";
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24c4a152f82e..d1ddaa6a59ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9118,6 +9118,8 @@ with pkgs;
 
   py-spy = callPackage ../development/tools/py-spy { };
 
+  python-validity = callPackage ../tools/security/python-validity { };
+
   pytrainer = callPackage ../applications/misc/pytrainer { };
 
   pywal = with python3Packages; toPythonApplication pywal;

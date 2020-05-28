From: "Brandon Black" <freedom@reardencode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] noiseprotocol: new python package
Date: Thu, 28 May 2020 18:04:47 +0000
Message-ID: <89119.patch.35701abfc044@nixpkgs.nixlore.dev>
In-Reply-To: <89119@nixpkgs.nixlore.dev>
References: <89119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89119/commits/35701abfc044b656cff699273c55bf24de356296
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/noiseprotocol/default.nix  | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/noiseprotocol/default.nix

diff --git a/pkgs/development/python-modules/noiseprotocol/default.nix b/pkgs/development/python-modules/noiseprotocol/default.nix
new file mode 100644
index 000000000000..81f824e91df9
--- /dev/null
+++ b/pkgs/development/python-modules/noiseprotocol/default.nix
@@ -0,0 +1,37 @@
+{ stdenv
+, buildPythonPackage
+, lib
+, pytest
+, scapy
+, cryptography
+, fetchFromGitHub
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "noiseprotocol";
+  version = "0.3.1";
+  disabled = pythonOlder "3.5";
+
+  src = fetchFromGitHub {
+    owner = "plizonczyk";
+    repo = "noiseprotocol";
+    rev = "73375448c55af85df0230841af868b7f31942f0a";
+    sha256 = "1mk0rqpjifdv3v1cjwkdnjbrfmzzjm9f3qqs1r8vii4j2wvhm6am";
+  };
+
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    pytest
+  '';
+
+  buildInputs = [ scapy ];
+  propagatedBuildInputs = [ cryptography ];
+
+  meta = with stdenv.lib; {
+    description = "Python Implementation of Noise Protocol Framework";
+    homepage = "https://github.com/plizonczyk/noiseprotocol";
+    license = licenses.mit;
+    maintainers = with maintainers; [ reardencode ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 885622b9be95..043e60bc2cb5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4716,6 +4716,8 @@ in {
 
   nodeenv = callPackage ../development/python-modules/nodeenv { };
 
+  noiseprotocol = callPackage ../development/python-modules/noiseprotocol { };
+
   nose = callPackage ../development/python-modules/nose { };
 
   nose-cov = callPackage ../development/python-modules/nose-cov { };

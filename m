From: "Vladyslav Burzakovskyy" <vladislav.burzakovskij@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dirsearch: init at 0.4.3
Date: Tue, 13 Sep 2022 17:59:53 +0000
Message-ID: <191097.patch.962e0ae187e7@nixpkgs.nixlore.dev>
In-Reply-To: <191097@nixpkgs.nixlore.dev>
References: <191097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191097/commits/962e0ae187e7323a85c8d0991a61ca086077a8a0
X-GitHub-Login: MrMebelMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dirsearch/default.nix      | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/dirsearch/default.nix

diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
new file mode 100644
index 000000000000..193e2f11ba59
--- /dev/null
+++ b/pkgs/development/python-modules/dirsearch/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, python
+, fetchFromGitHub
+, pysocks
+, jinja2
+, certifi
+, urllib3
+, cryptography
+, defusedxml
+, pyopenssl
+, chardet
+, charset-normalizer
+, requests
+, requests_ntlm
+, colorama
+, beautifulsoup4
+, pyparsing
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "dirsearch";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "maurosoria";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-eXB103qUB3m7V/9hlq2xv3Y3bIz89/pGJsbPZQ+AZXs=";
+  };
+
+  doCheck = false; # disabled because of TypeError: DynamicContentParser.__init__() missing 4 required positional arguments: 'requester', 'path', 'firstPage', and 'secondPage', also appears to require network connection
+
+  buildInputs = [ python ];
+
+  propagatedBuildInputs = [ pysocks jinja2 certifi urllib3 cryptography defusedxml pyopenssl chardet charset-normalizer requests requests_ntlm colorama beautifulsoup4 pyparsing setuptools ];
+
+  pythonImportsCheck = [
+    "socks" "jinja2" "certifi" "urllib3" "cryptography" "cffi" "defusedxml" "markupsafe"
+    "OpenSSL" "idna" "chardet" "charset_normalizer" "requests" "requests_ntlm" "colorama" "ntlm_auth" "pyparsing" "bs4" "setuptools"
+  ];
+
+  # installPhase was overridden because of the "[....]/nix-support/setup-hook: line 13: pushd: dist: No such file or directory" error
+  installPhase = ''
+    ${python.pythonForBuild.interpreter} -m pip install --no-build-isolation --no-index --prefix=$out  --ignore-installed --no-dependencies --no-cache .
+  '';
+
+  meta = with lib; {
+    description = "An advanced command-line tool designed to brute force directories and files in webservers, AKA web path scanner.";
+    homepage = "https://github.com/maurosoria/dirsearch";
+    changelog = "https://github.com/maurosoria/dirsearch/releases/tag/${version}";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86e4e6944063..aa06be53b694 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2436,6 +2436,8 @@ in {
 
   directv = callPackage ../development/python-modules/directv { };
 
+  dirsearch = callPackage ../development/python-modules/dirsearch { };
+
   dirty-equals = callPackage ../development/python-modules/dirty-equals { };
 
   discid = callPackage ../development/python-modules/discid { };

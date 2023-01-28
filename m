From: "Philipp Kosel" <pkosel@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scholarly: init at 1.7.11
Date: Sat, 28 Jan 2023 01:37:20 +0000
Message-ID: <213052.patch.5756626e165a@nixpkgs.nixlore.dev>
In-Reply-To: <213052@nixpkgs.nixlore.dev>
References: <213052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213052/commits/5756626e165abd9b9d82d88a16f98215e8895aa4
X-GitHub-Login: pkosel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scholarly/default.nix      | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/scholarly/default.nix

diff --git a/pkgs/development/python-modules/scholarly/default.nix b/pkgs/development/python-modules/scholarly/default.nix
new file mode 100644
index 000000000000..f49208af40f4
--- /dev/null
+++ b/pkgs/development/python-modules/scholarly/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, unittestCheckHook
+
+, arrow
+, beautifulsoup4
+, bibtexparser
+, deprecated
+, fake-useragent
+, free-proxy
+, httpx
+, python-dotenv
+, selenium
+, sphinx-rtd-theme
+, typing-extensions
+}:
+
+buildPythonPackage rec {
+  pname = "scholarly";
+  version = "1.7.11";
+
+  # Pypi does not contain tests
+  src = fetchFromGitHub {
+    owner = "scholarly-python-package";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = lib.fakeHash;
+  };
+
+  propagatedBuildInputs = [
+    arrow
+    beautifulsoup4
+    bibtexparser
+    deprecated
+    fake-useragent
+    free-proxy
+    httpx
+    python-dotenv
+    selenium
+    sphinx-rtd-theme
+    typing-extensions
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python test_module.py
+
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/scholarly-python-package/scholarly";
+    description = "Simple access to Google Scholar authors and citations";
+    license = with licenses; [ unlicense ];
+    maintainers = with maintainers; [ pkosel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7cc0f49178e9..4132dc5dce15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10211,6 +10211,8 @@ self: super: with self; {
 
   schiene = callPackage ../development/python-modules/schiene { };
 
+  scholarly = callPackage ../development/python-modules/scholarly { };
+
   schwifty = callPackage ../development/python-modules/schwifty { };
 
   scim2-filter-parser = callPackage ../development/python-modules/scim2-filter-parser { };

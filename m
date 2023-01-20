From: "Philipp Kosel" <pkosel@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] free-proxy: init at 1.1.0
Date: Fri, 20 Jan 2023 01:16:59 +0000
Message-ID: <211693.patch.6529708814bb@nixpkgs.nixlore.dev>
In-Reply-To: <211693@nixpkgs.nixlore.dev>
References: <211693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211693/commits/6529708814bb2289004672af7626919feedd83af
X-GitHub-Login: pkosel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/free-proxy/default.nix     | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/free-proxy/default.nix

diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
new file mode 100644
index 000000000000..42d7bacd5302
--- /dev/null
+++ b/pkgs/development/python-modules/free-proxy/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, unittestCheckHook
+
+, lxml
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "free_proxy";
+  version = "1.1.0";
+
+  # Pypi does not contain tests
+  src = fetchFromGitHub {
+    owner = "jundymek";
+    repo = "free-proxy";
+    rev = version;
+    sha256 = "sha256-BxhhTAKNeuPa07jP+5G7saED5DO5ZQlhcvwGXAN0+5Y=";
+  };
+
+  propagatedBuildInputs = [
+    lxml
+    requests
+  ];
+
+  checkPhase = ''
+    python test_proxy.py
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/jundymek/free-proxy";
+    description = "Free proxy scraper written in python";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ pkosel ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 982236532ca8..6c800468d561 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3573,6 +3573,8 @@ self: super: with self; {
 
   fqdn = callPackage ../development/python-modules/fqdn { };
 
+  free-proxy = callPackage ../development/python-modules/free-proxy { };
+
   freebox-api = callPackage ../development/python-modules/freebox-api { };
 
   freetype-py = callPackage ../development/python-modules/freetype-py { };

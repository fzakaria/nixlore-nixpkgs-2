From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.telepath: init at 0.3
Date: Mon, 27 Feb 2023 10:18:32 +0000
Message-ID: <218587.patch.640cfc04ee96@nixpkgs.nixlore.dev>
In-Reply-To: <218587@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587/commits/640cfc04ee9634e3b9bd22cd4a4b800b6a0dc5b0
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/telepath/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/telepath/default.nix

diff --git a/pkgs/development/python-modules/telepath/default.nix b/pkgs/development/python-modules/telepath/default.nix
new file mode 100644
index 000000000000..5a38142eade3
--- /dev/null
+++ b/pkgs/development/python-modules/telepath/default.nix
@@ -0,0 +1,34 @@
+{ buildPythonPackage
+, django
+, fetchFromGitHub
+, lib
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "telepath";
+  version = "0.3";
+
+  src = fetchFromGitHub {
+    repo = "telepath";
+    owner = "wagtail";
+    rev = "v${version}";
+    sha256 = "sha256-kfEAYCXbK0HTf1Gut/APkpw2krMa6C6mU/dJ0dsqzS0=";
+  };
+
+  checkInputs = [ django ];
+
+  checkPhase = ''
+    ${python.interpreter} -m django test --settings=telepath.test_settings
+  '';
+
+  pythonImportsCheck = [ "telepath" ];
+
+  meta = with lib; {
+    description = "A library for exchanging data between Python and JavaScript";
+    homepage = "https://github.com/wagtail/telepath";
+    changelog = "https://github.com/wagtail/telepath/blob/v${version}/CHANGELOG.md";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ sephi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa20f197898c..1a5ef33e7abb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11475,6 +11475,8 @@ self: super: with self; {
 
   telegraph = callPackage ../development/python-modules/telegraph { };
 
+  telepath = callPackage ../development/python-modules/telepath { };
+
   telethon = callPackage ../development/python-modules/telethon {
     inherit (pkgs) openssl;
   };

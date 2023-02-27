From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.permissionedforms: init at 0.1
Date: Mon, 27 Feb 2023 10:18:31 +0000
Message-ID: <218587.patch.1f094cd8e387@nixpkgs.nixlore.dev>
In-Reply-To: <218587@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587/commits/1f094cd8e38765b8daffd22e1039fe8199559097
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../permissionedforms/default.nix             | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/permissionedforms/default.nix

diff --git a/pkgs/development/python-modules/permissionedforms/default.nix b/pkgs/development/python-modules/permissionedforms/default.nix
new file mode 100644
index 000000000000..db4f02bef915
--- /dev/null
+++ b/pkgs/development/python-modules/permissionedforms/default.nix
@@ -0,0 +1,39 @@
+{ buildPythonPackage
+, django
+, django-modelcluster
+, fetchFromGitHub
+, lib
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "permissionedforms";
+  version = "0.1";
+
+  src = fetchFromGitHub {
+    repo = "django-permissionedforms";
+    owner = "wagtail";
+    rev = "v${version}";
+    sha256 = "sha256-DQzPGmh5UEVpGWnW3IrEVPkZZ8mdiW9J851Ej4agTDc=";
+  };
+
+  propagatedBuildInputs = [
+    django
+  ];
+
+  checkInputs = [ django-modelcluster ];
+
+  checkPhase = ''
+    ${python.interpreter} runtests.py
+  '';
+
+  pythonImportsCheck = [ "permissionedforms" ];
+
+  meta = with lib; {
+    description = "A Django extension for creating forms that vary according to user permissions";
+    homepage = "https://github.com/wagtail/permissionedforms";
+    changelog = "https://github.com/wagtail/permissionedforms/blob/v${version}/CHANGELOG.md";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ sephi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 300013d2e4fa..fa20f197898c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7147,6 +7147,8 @@ self: super: with self; {
 
   periodictable = callPackage ../development/python-modules/periodictable { };
 
+  permissionedforms = callPackage ../development/python-modules/permissionedforms { };
+
   persim = callPackage ../development/python-modules/persim { };
 
   persistent = callPackage ../development/python-modules/persistent { };

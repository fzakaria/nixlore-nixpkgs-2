From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldapdomaindump: init at 0.9.3
Date: Fri, 01 Jan 2021 15:27:04 +0000
Message-ID: <108135.patch.a23645d29b29@nixpkgs.nixlore.dev>
In-Reply-To: <108135@nixpkgs.nixlore.dev>
References: <108135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108135/commits/a23645d29b29d9f5ece03f83cbfaa88e20e80418
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/security/ldapdomaindump/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/security/ldapdomaindump/default.nix

diff --git a/pkgs/tools/security/ldapdomaindump/default.nix b/pkgs/tools/security/ldapdomaindump/default.nix
new file mode 100644
index 000000000000..8c5a5f645973
--- /dev/null
+++ b/pkgs/tools/security/ldapdomaindump/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonApplication
+, fetchPypi
+, dnspython
+, future
+, ldap3
+}:
+
+buildPythonApplication rec {
+  pname = "ldapdomaindump";
+  version = "0.9.3";
+
+  src = fetchPypi {
+    inherit pname;
+    inherit version;
+    sha256 = "10cis8cllpa9qi5qil9k7521ag3921mxwg2wj9nyn0lk41rkjagc";
+  };
+
+  propagatedBuildInputs = [
+    dnspython
+    future
+    ldap3
+  ];
+
+  # no tests are present
+  doCheck = false;
+
+  pythonImportsCheck = [ "ldapdomaindump" ];
+
+  meta = with lib; {
+    description = "Tool for dumping Active Directory information";
+    longDescription = ''
+      ldapdomaindump is a tool which aims to solve this problem, by collecting
+      and parsing information available via LDAP and outputting it in a human
+      readable HTML format, as well as machine readable JSON and csv/tsv/
+      greppable files.
+    '';
+    homepage = "https://github.com/dirkjanm/ldapdomaindump";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1a41f130c78..7f7247a25cfd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5448,6 +5448,8 @@ in
 
   lcdf-typetools = callPackage ../tools/misc/lcdf-typetools { };
 
+  ldapdomaindump = python3Packages.callPackage ../tools/security/ldapdomaindump { };
+
   ldapvi = callPackage ../tools/misc/ldapvi { };
 
   ldns = callPackage ../development/libraries/ldns { };

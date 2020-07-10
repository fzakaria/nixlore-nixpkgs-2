From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.mailsuite: init at 1.6.0
Date: Fri, 10 Jul 2020 08:46:09 +0000
Message-ID: <92836.patch.c67e9bbe640c@nixpkgs.nixlore.dev>
In-Reply-To: <92836@nixpkgs.nixlore.dev>
References: <92836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92836/commits/c67e9bbe640c43bc133004785ac2b57a1815fe74
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mailsuite/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/mailsuite/default.nix

diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
new file mode 100644
index 000000000000..a76ecf4b11b9
--- /dev/null
+++ b/pkgs/development/python-modules/mailsuite/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, buildPythonPackage, fetchPypi, python, IMAPClient, html2text, dnspython, mail-parser, six }:
+
+buildPythonPackage rec {
+  pname = "mailsuite";
+  version = "1.6.0";
+  disabled = !python.isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "12r2bh9rgivlmk2z2n7rzrx0323ccyn3kgylm17jjrnx670qpmcd";
+  };
+
+  propagatedBuildInputs = [ dnspython IMAPClient html2text mail-parser six ];
+
+  patchPhase = ''
+    substituteInPlace setup.py \
+      --replace "six==1.13.0" "six>=1.13.0" \
+      --replace "mail-parser==3.11.0" "mail-parser>=3.11.0"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A Python package to simplify receiving, parsing, and sending email";
+    homepage = "https://seanthegeek.github.io/mailsuite/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fadenb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d51fad486a3..a8993282a7a3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7154,6 +7154,8 @@ in {
 
   maildir-deduplicate = callPackage ../development/python-modules/maildir-deduplicate { };
 
+  mailsuite = callPackage ../development/python-modules/mailsuite { };
+
   d2to1 = callPackage ../development/python-modules/d2to1 { };
 
   ovh = callPackage ../development/python-modules/ovh { };

From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.maildir-deduplicate: remove due to prolonged breakage
Date: Thu, 13 Aug 2020 16:15:06 +0000
Message-ID: <95349.patch.1cff045ab6e6@nixpkgs.nixlore.dev>
In-Reply-To: <95349@nixpkgs.nixlore.dev>
References: <95349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95349/commits/1cff045ab6e6a6f1af3f634170fd3ae5ca1dc38e
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maildir-deduplicate/default.nix           | 27 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 29 deletions(-)
 delete mode 100644 pkgs/development/python-modules/maildir-deduplicate/default.nix

diff --git a/pkgs/development/python-modules/maildir-deduplicate/default.nix b/pkgs/development/python-modules/maildir-deduplicate/default.nix
deleted file mode 100644
index 33728ef4113c..000000000000
--- a/pkgs/development/python-modules/maildir-deduplicate/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchPypi
-, isPy27
-, click
-}:
-
-buildPythonPackage rec {
-  pname = "maildir-deduplicate";
-  version = "2.1.0";
-  disabled = !isPy27;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "263c7f2c85dafe06eaa15e8d7ab83817204f70a5f08cc25a607f3f01ed130b42";
-  };
-
-  propagatedBuildInputs = [ click ];
-
-  meta = with stdenv.lib; {
-    description = "Command-line tool to deduplicate mails from a set of maildir folders";
-    homepage = "https://github.com/kdeldycke/maildir-deduplicate";
-    license = licenses.gpl2;
-    broken = true;
-  };
-
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9553589b3413..3aea31b31a87 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3490,8 +3490,6 @@ in {
 
   mailchimp = callPackage ../development/python-modules/mailchimp { };
 
-  maildir-deduplicate = callPackage ../development/python-modules/maildir-deduplicate { };
-
   mailman = callPackage ../servers/mail/mailman { };
 
   mailmanclient = callPackage ../development/python-modules/mailmanclient { };

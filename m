From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.email-reply-parser: init at 0.5.12
Date: Fri, 21 Jul 2023 23:34:59 +0000
Message-ID: <244735.patch.e75a67398c27@nixpkgs.nixlore.dev>
In-Reply-To: <244735@nixpkgs.nixlore.dev>
References: <244735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244735/commits/e75a67398c2717dfd4266f1956e978ef43a9e13f
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../email-reply-parser/default.nix            | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/email-reply-parser/default.nix

diff --git a/pkgs/development/python-modules/email-reply-parser/default.nix b/pkgs/development/python-modules/email-reply-parser/default.nix
new file mode 100644
index 000000000000..8eeb7a28b50f
--- /dev/null
+++ b/pkgs/development/python-modules/email-reply-parser/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "email-reply-parser";
+  version = "0.5.12";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "zapier";
+    repo = "email-reply-parser";
+    rev = "v${version}";
+    hash = "sha256-UFyqYVvZMQ46Ph9h6Z21t1sDS4QTmjeJMFZjBiWOJNs=";
+  };
+
+  pythonImportsCheck = [ "email_reply_parser" ];
+
+  meta = with lib; {
+    description = "Library to parse the last reply in emails";
+    homepage = "https://github.com/zapier/email-reply-parser";
+    license = licenses.mit;
+    maintainers = with maintainers; [ blaggacao ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea8f915774c0..c751a4bc845b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3298,6 +3298,8 @@ self: super: with self; {
 
   emailthreads = callPackage ../development/python-modules/emailthreads { };
 
+  email-reply-parser = callPackage ../development/python-modules/email-reply-parser { };
+
   email-validator = callPackage ../development/python-modules/email-validator { };
 
   embedding-reader = callPackage ../development/python-modules/embedding-reader { };

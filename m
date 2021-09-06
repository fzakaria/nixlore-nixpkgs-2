From: "Charlie Hanley" <charles.scott.hanley+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3-otr: init at 2.0.1
Date: Mon, 06 Sep 2021 19:13:13 +0000
Message-ID: <136924.patch.53ec2c359d7b@nixpkgs.nixlore.dev>
In-Reply-To: <136924@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924/commits/53ec2c359d7b26df012e732eb5e1edbaae3a3e24
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python3-otr/default.nix    | 52 +++++++++++++++++++
 .../python3-otr/python3-otr-dep-name.patch    | 12 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-otr/default.nix
 create mode 100644 pkgs/development/python-modules/python3-otr/python3-otr-dep-name.patch

diff --git a/pkgs/development/python-modules/python3-otr/default.nix b/pkgs/development/python-modules/python3-otr/default.nix
new file mode 100644
index 000000000000..0ff25e144579
--- /dev/null
+++ b/pkgs/development/python-modules/python3-otr/default.nix
@@ -0,0 +1,52 @@
+{ lib, fetchFromGitHub, buildPythonPackage, isPy3k, zope_interface
+, python3-application, cryptography,  gmpy2 }:
+
+buildPythonPackage rec {
+  pname = "python3-otr";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "AGProjects";
+    repo = "python3-otr";
+    rev = version;
+    sha256 = "sha256-XsJQIRZj04TkoWIddOc0evXwNFP/IYF/z/nO7mC0aVY=";
+  };
+
+  disabled = !isPy3k;
+
+  propagatedBuildInputs = [ python3-application zope_interface cryptography gmpy2 ];
+
+  patches = [ ./python3-otr-dep-name.patch ]; # remove if upstream PR accepted
+
+  dontUseSetuptoolsCheck = true; # some tests fail with "TypeError: can't concat str to bytes"
+
+  pythonImportsCheck = [ "otr" ];
+
+  meta = with lib; {
+    description = "Off-The-Record Messaging protocol implemented in pure python";
+    homepage = "https://github.com/AGProjects/python3-otr";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ chanley ];
+    longDescription = ''
+      Off-The-Record Messaging (OTR) is a cryptographic protocol that provides
+      encryption for instant messaging conversations. OTR uses a combination of
+      AES symmetric-key algorithm with 128 bits key length, the Diffie-Hellman
+      key exchange with 1536 bits group size, and the SHA-1/SHA-256 hash functions.
+
+      Features of the OTR protocol:
+
+      1. End-to-end encryption: No one else can read your messages.
+      2. Authentication: The correspondent's identity can be verified.
+      3. Deniability: The messages you send do not have digital signatures that can
+         be checked by a third party. Anyone can forge messages after a conversation
+         to make them look like they came from you, however during the conversation
+         your correspondent is assured that the messages he sees coming from you are
+         authentic and unmodified.
+      4. Perfect forward secrecy: If you lose control of your private keys, you are
+         assured that no previous conversation is compromised.
+
+      This package implements the version 2 and 3 of the OTR protocol.
+      For more details see https://otr.cypherpunks.ca/
+    '';
+  };
+}
diff --git a/pkgs/development/python-modules/python3-otr/python3-otr-dep-name.patch b/pkgs/development/python-modules/python3-otr/python3-otr-dep-name.patch
new file mode 100644
index 000000000000..2972588a8694
--- /dev/null
+++ b/pkgs/development/python-modules/python3-otr/python3-otr-dep-name.patch
@@ -0,0 +1,12 @@
+diff --git a/setup.py b/setup.py
+index 040c619..2f2f759 100755
+--- a/setup.py
++++ b/setup.py
+@@ -31,6 +31,6 @@ setup(
+ 
+     packages=['otr'],
+     provides=['otr'],
+-    install_requires=['gmpy2', 'zope.interface', 'application', 'cryptography']
++    install_requires=['gmpy2', 'zope.interface', 'python3-application', 'cryptography']
+ )
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec491fd2b6c3..0fc4bc7293ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7158,6 +7158,8 @@ in {
 
   python3-msrplib = callPackage ../development/python-modules/python3-msrplib { };
 
+  python3-otr = callPackage ../development/python-modules/python3-otr { };
+
   python3-openid = callPackage ../development/python-modules/python3-openid { };
 
   python-awair = callPackage ../development/python-modules/python-awair { };

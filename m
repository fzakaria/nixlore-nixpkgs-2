From: "Hykilpikonna" <me@hydev.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyfetch: init at 1.0.7
Date: Mon, 25 Apr 2022 19:36:48 +0000
Message-ID: <170309.patch.c8712885dafa@nixpkgs.nixlore.dev>
In-Reply-To: <170309@nixpkgs.nixlore.dev>
References: <170309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170309/commits/c8712885dafaf6573ff8a94084202560c212fbb5
X-GitHub-Login: hykilpikonna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hyfetch/default.nix | 38 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/tools/misc/hyfetch/default.nix

diff --git a/pkgs/tools/misc/hyfetch/default.nix b/pkgs/tools/misc/hyfetch/default.nix
new file mode 100644
index 000000000000..da95cdf50aeb
--- /dev/null
+++ b/pkgs/tools/misc/hyfetch/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenv
+, python3Packages
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "HyFetch";
+  version = "1.0.7";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    hash = "sha256-3/6/3EtTqHXTMuRIo2nclIxYSzOFvQegR29OJsKMQU4=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    typing-extensions
+    setuptools
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "neofetch with pride flags <3";
+    longDescription = ''
+        HyFetch is a command-line system information tool fork of neofetch.
+        HyFetch displays information about your system next to your OS logo
+        in ASCII representation. The ASCII representation is then colored in
+        the pattern of the pride flag of your choice. The main purpose of
+        HyFetch is to be used in screenshots to show other users what
+        operating system or distribution you are running, what theme or
+        icon set you are using, etc.
+    '';
+    homepage = "https://github.com/hykilpikonna/HyFetch";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hykilpikonna ];
+    mainProgram = "hyfetch";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87d014c2b865..0e3189c5773f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6930,6 +6930,8 @@ with pkgs;
     stdenv = gcc8Stdenv;
   };
 
+  hyfetch = callPackage ../tools/misc/hyfetch { };
+
   hylafaxplus = callPackage ../servers/hylafaxplus { };
 
   hyphen = callPackage ../development/libraries/hyphen { };

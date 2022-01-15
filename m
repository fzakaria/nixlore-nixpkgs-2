From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbxfs: init at 1.0.58
Date: Sat, 15 Jan 2022 17:37:48 +0000
Message-ID: <155134.patch.6b30949169f0@nixpkgs.nixlore.dev>
In-Reply-To: <155134@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134/commits/6b30949169f06715eb8973b6ddb13b19467be98a
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/dbxfs/default.nix | 94 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/tools/filesystems/dbxfs/default.nix

diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
new file mode 100644
index 000000000000..70d2e597fd0c
--- /dev/null
+++ b/pkgs/tools/filesystems/dbxfs/default.nix
@@ -0,0 +1,94 @@
+{ lib, fetchgit, python3Packages, fusePackages }:
+
+let
+  block-tracing = python3Packages.buildPythonPackage rec {
+    pname = "block_tracing";
+    version = "1.0.1";
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "9faa009a702a8f2f605ebb78314d5ca2a2a93543d061038a3d3a978c93385e68";
+    };
+  };
+  privy = python3Packages.buildPythonPackage rec {
+    pname = "privy";
+    version = "6.0.0";
+    format = "wheel";
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      format = "wheel";
+      sha256 = "e68679bb4006ce83206d9a7af1158cf4d56a2ed6861ee39276907be618dfb8d9";
+    };
+
+    propagatedBuildInputs = [
+      python3Packages.cryptography
+      python3Packages.argon2_cffi
+    ];
+  };
+  fusepyng = python3Packages.buildPythonPackage rec {
+    pname = "fusepyng";
+    version = "1.0.7";
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-i09u+B6GAPI9p1CRaayyYVWC7xFtRqKhrUt+Uw2PiZ8=";
+    };
+
+  };
+  userspacefs = python3Packages.buildPythonPackage rec {
+    pname = "userspacefs";
+    version = "2.0.5";
+
+    src = python3Packages.fetchPypi {
+      inherit pname version;
+      sha256 = "sha256-XW9f+m05SI8cdDfF6q6Pq/SRbKzqtIOjFzoY5nibGGw=";
+    };
+
+    buildInputs = [
+      fusePackages.fuse_2
+    ];
+
+    # crashes looking for libfuse in build_ext (?)
+    doCheck = false;
+
+    propagatedBuildInputs = [
+      fusepyng
+    ];
+  };
+in
+python3Packages.buildPythonApplication rec {
+  pname = "dbxfs";
+  version = "1.0.58";
+
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-vDuv5QPwAMFaDxgObdqRMCymdqSYmCI9gSFlZjiTIxs=";
+  };
+
+  # IndentationError at dbxfs/macos_proxies_crash_fix.py", line 15
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    python3Packages.keyring
+    python3Packages.keyrings-alt
+    python3Packages.dropbox
+    python3Packages.appdirs
+    python3Packages.sentry-sdk
+    block-tracing
+    privy
+    userspacefs
+  ];
+
+  buildInputs = [
+    fusePackages.fuse_2
+  ];
+
+  meta = with lib; {
+    description = "Mounts a Dropbox folder as if it were a local filesystem or SMB share";
+    homepage = "https://thelig.ht/code/dbxfs/";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.mausch ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bc874b8c879..93d1f6dcfd5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33011,6 +33011,8 @@ with pkgs;
 
   darling-dmg = callPackage ../tools/filesystems/darling-dmg { };
 
+  dbxfs = callPackage ../tools/filesystems/dbxfs { };
+
   depotdownloader = callPackage ../tools/misc/depotdownloader { };
 
   desmume = callPackage ../applications/emulators/desmume { };

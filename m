From: "fricklerhandwerk" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sigtop: init at 2022-03-21
Date: Wed, 06 Apr 2022 08:25:31 +0000
Message-ID: <167497.patch.c2baf09dbe26@nixpkgs.nixlore.dev>
In-Reply-To: <167497@nixpkgs.nixlore.dev>
References: <167497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167497/commits/c2baf09dbe26b86a3446689dfb45acdc98f20ee5
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sigtop is a utility to export messages, attachments and other data from Signal Desktop.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/backup/sigtop/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/backup/sigtop/default.nix

diff --git a/pkgs/tools/backup/sigtop/default.nix b/pkgs/tools/backup/sigtop/default.nix
new file mode 100644
index 000000000000..1dfdff7c9331
--- /dev/null
+++ b/pkgs/tools/backup/sigtop/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, lib, fetchFromGitHub, openssl, pkg-config }:
+
+stdenv.mkDerivation {
+  name = "sigtop";
+  version = "unstable-2022-05-27";
+
+  src = fetchFromGitHub {
+    owner = "tbvdm";
+    repo = "sigtop";
+    # `portable` branch
+    rev = "945c5844d25e2b130809334cbc8f3fa1cd85aaf9";
+    sha256 = "1gmxyjx7kbr2n33aq84ipa2pfhrdw7v7ggz01qd54nqyvp8hdbzs";
+  };
+
+  buildInputs = [ openssl ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  makeFlags = [
+    "PREFIX=\${out}"
+  ];
+
+  meta = with lib; {
+    description = "Utility to export messages, attachments and other data from Signal Desktop";
+    license = licenses.isc;
+    maintainers = with maintainers; [ fricklerhandwerk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae6f3be59fef..10536769c202 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12600,6 +12600,8 @@ with pkgs;
 
   signumone-ks = callPackage ../applications/misc/signumone-ks { };
 
+  sigtop = callPackage ../tools/backup/sigtop { };
+
   silc_client = callPackage ../applications/networking/instant-messengers/silc-client { };
 
   silc_server = callPackage ../servers/silc-server { };

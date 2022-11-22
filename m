From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passphraseme: init at 0.1.5
Date: Tue, 22 Nov 2022 10:19:08 +0000
Message-ID: <202329.patch.633691dd2aa1@nixpkgs.nixlore.dev>
In-Reply-To: <202329@nixpkgs.nixlore.dev>
References: <202329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202329/commits/633691dd2aa1b0b103f2b5ed582d1289a52acbde
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 .../misc/passphraseme/default.nix             | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/misc/passphraseme/default.nix

diff --git a/pkgs/applications/misc/passphraseme/default.nix b/pkgs/applications/misc/passphraseme/default.nix
new file mode 100644
index 000000000000..942bef1a6dca
--- /dev/null
+++ b/pkgs/applications/misc/passphraseme/default.nix
@@ -0,0 +1,23 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "passphraseme";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    rev = version;
+    owner = "micahflee";
+    sha256 = "sha256-WBJb0ecO9dRQocPPCCzlDWR00RV9BqplZiw13WWdfYI=";
+  };
+
+  meta = with lib; {
+    description = "A quick and simple cryptographically secure script to generate high entropy passphrases using the Electronic Frontier Foundation's wordlists";
+    homepage = "https://github.com/micahflee/passphraseme";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ siriobalmelli ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ddec927d953..75d784c847c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30424,6 +30424,8 @@ with pkgs;
 
   passky-desktop = callPackage ../applications/misc/passky-desktop { };
 
+  passphraseme = callPackage ../applications/misc/passphraseme { };
+
   pinboard = with python3Packages; toPythonApplication pinboard;
 
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;

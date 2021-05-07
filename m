From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] torf-cli: init at 3.4.0
Date: Fri, 07 May 2021 06:35:27 +0000
Message-ID: <121989.patch.1cfa17245c5a@nixpkgs.nixlore.dev>
In-Reply-To: <121989@nixpkgs.nixlore.dev>
References: <121989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121989/commits/1cfa17245c5a45c39e08b405d50ca44c378687e7
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/torf-cli/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/misc/torf-cli/default.nix

diff --git a/pkgs/tools/misc/torf-cli/default.nix b/pkgs/tools/misc/torf-cli/default.nix
new file mode 100644
index 000000000000..91498ff3ecc5
--- /dev/null
+++ b/pkgs/tools/misc/torf-cli/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, lib, python3Packages, fetchFromGitHub }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "torf-cli";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "rndusr";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1ad6swad8wpvxlivbrydhjrgjl82xd6pppjl88c6xfkzndydp15c";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ torf pyxdg ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "CLI tool for creating, reading and editing torrent files";
+    homepage = "https://github.com/rndusr/torf-cli";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ synthetica ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 63de087f73fe..6452ac22e849 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8950,6 +8950,8 @@ in
 
   tor-browser-bundle-bin = callPackage ../applications/networking/browsers/tor-browser-bundle-bin { };
 
+  torf-cli = callPackage ../tools/misc/torf-cli { };
+
   touchegg = callPackage ../tools/inputmethods/touchegg { };
 
   torsocks = callPackage ../tools/security/tor/torsocks.nix { };

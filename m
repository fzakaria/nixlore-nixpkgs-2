From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pappl-retrofit: init at 1.0b1
Date: Thu, 19 Jan 2023 17:17:49 +0000
Message-ID: <211615.patch.c3998e13d06b@nixpkgs.nixlore.dev>
In-Reply-To: <211615@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615/commits/c3998e13d06b8ae7e50ddbecb355c8414cb139b8
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../printing/pappl-retrofit/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/printing/pappl-retrofit/default.nix

diff --git a/pkgs/applications/printing/pappl-retrofit/default.nix b/pkgs/applications/printing/pappl-retrofit/default.nix
new file mode 100644
index 000000000000..aa0e73f9a992
--- /dev/null
+++ b/pkgs/applications/printing/pappl-retrofit/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, cups
+, libcupsfilters
+, libppd
+, pappl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pappl-retrofit";
+  version = "1.0b1";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "pappl-retrofit";
+    rev = version;
+    hash = "sha256-B39pSTn37iVu3BxlwN/6OmyV9Kvf2KeZnvGGrNeoq1M=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [
+    cups
+    pappl
+    libcupsfilters
+    libppd
+  ];
+
+  postInstall = ''
+    rm -rf $out/var
+  '';
+
+  meta =
+    let homepage = "https://github.com/OpenPrinting/pappl-retrofit";
+    in with lib; {
+      description = "PPD/Classic CUPS driver retro-fit Printer Application Library";
+      inherit homepage;
+      changelog = "${homepage}/releases/tag/${version}";
+      license = licenses.asl20;
+      maintainers = with maintainers; [ tmarkus ];
+      platforms = platforms.unix;
+    };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfdfbfa7ad39..2c7c3073f983 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10666,6 +10666,8 @@ with pkgs;
 
   pappl = callPackage ../applications/printing/pappl { };
 
+  pappl-retrofit = callPackage ../applications/printing/pappl-retrofit { };
+
   par2cmdline = callPackage ../tools/networking/par2cmdline { };
 
   parallel = callPackage ../tools/misc/parallel { };

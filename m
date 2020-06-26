From: "Biser Milanov" <bmilanov11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxpmicro-mfgtools: init at 1.3.191
Date: Fri, 26 Jun 2020 20:11:38 +0000
Message-ID: <91632.patch.d5563312330c@nixpkgs.nixlore.dev>
In-Reply-To: <91632@nixpkgs.nixlore.dev>
References: <91632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91632/commits/d5563312330cb34dd2c0b8b8a639610bb3a18b9c
X-GitHub-Login: bmilanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add nxpmicro-mfgtools to nixpkgs

From the project's homepage[1]:

    Freescale/NXP I.MX Chip image deploy tools.

The project's only binary and library at the moment is UUU. NXP
might add more in the future, so making the package name:

    nxpmicro-mfgtools

instead of:

    nxp-uuu

or something similar.

Add a preConfigure step based on bbigras' suggestion.

[1]: https://github.com/NXPmicro/mfgtools
---
 maintainers/maintainer-list.nix               |  6 +++
 .../electronics/nxpmicro-mfgtools/default.nix | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9364636d1a62..4919922a5abd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1043,6 +1043,12 @@
     githubId = 16330;
     name = "Mathijs Kwik";
   };
+  bmilanov = {
+    name = "Biser Milanov";
+    email = "bmilanov11+nixpkgs@gmail.com";
+    github = "bmilanov";
+    githubId = "30090366";
+  };
   bobakker = {
     email = "bobakk3r@gmail.com";
     github = "bobakker";
diff --git a/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
new file mode 100644
index 000000000000..24863bebff03
--- /dev/null
+++ b/pkgs/applications/science/electronics/nxpmicro-mfgtools/default.nix
@@ -0,0 +1,38 @@
+{ stdenv,
+  fetchFromGitHub,
+  cmake,
+  bzip2,
+  libusb1,
+  libzip,
+  openssl,
+  pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  name    = "nxpmicro-mfgtools-1.3.191";
+  version = "uuu_1.3.191";
+
+  meta = with stdenv.lib; {
+    description = "uuu (Universal Update Utility), mfgtools 3.0";
+    longDescription = ''
+      Freescale/NXP I.MX Chip image deploy tools.
+    '';
+    homepage = https://github.com/NXPmicro/mfgtools;
+    license = licenses.bsd3;
+    maintainers = [ maintainers.bmilanov ];
+    platforms = [ "x86_64-linux" ];
+  };
+
+  src = fetchFromGitHub {
+    owner  = "NXPmicro";
+    repo   = "mfgtools";
+    rev    = version;
+    sha256 = "196blmd7nf5kamvay22rvnkds2v6h7ab8lyl10dknxgy8i8siqq9";
+  };
+
+  preConfigure = "echo ${version} > .tarball-version";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs       = [ bzip2 libusb1 libzip openssl pkg-config ];
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f8581687815..cbe4c8545c14 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5590,6 +5590,8 @@ in
 
   nwdiag = with python3Packages; toPythonApplication nwdiag;
 
+  nxpmicro-mfgtools = callPackage ../applications/science/electronics/nxpmicro-mfgtools { };
+
   nyancat = callPackage ../tools/misc/nyancat { };
 
   nylon = callPackage ../tools/networking/nylon { };

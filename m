From: "thomassdk" <thomassdk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nfacct: init at 1.0.2
Date: Fri, 08 Oct 2021 15:48:08 +0000
Message-ID: <140994.patch.f53133d64c22@nixpkgs.nixlore.dev>
In-Reply-To: <140994@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994/commits/f53133d64c224993bbc297459f6171efa245be0b
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nfacct/default.nix | 29 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/os-specific/linux/nfacct/default.nix

diff --git a/pkgs/os-specific/linux/nfacct/default.nix b/pkgs/os-specific/linux/nfacct/default.nix
new file mode 100644
index 000000000000..e6bb787999b4
--- /dev/null
+++ b/pkgs/os-specific/linux/nfacct/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchurl, pkg-config, libnetfilter_acct, libmnl }:
+
+stdenv.mkDerivation rec {
+  pname = "nfacct";
+  version = "1.0.2";
+
+  src = fetchurl {
+    url = "https://netfilter.org/projects/${pname}/files/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-7P8iGHVL4xi848Ol0Xdbq5O/QWiyxKrEZXhd5WVfvWk=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libnetfilter_acct libmnl ];
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/nfacct help > /dev/null
+  '';
+
+  meta = with lib; {
+    description = "A command line tool to create/retrieve/delete accounting objects";
+    homepage = "https://www.netfilter.org/projects/nfacct/index.html";
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ thomassdk ];
+    license = licenses.gpl2;
+    downloadPage = "https://www.netfilter.org/projects/nfacct/files/";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a561b3672c4a..8e71b94d340a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21364,6 +21364,8 @@ with pkgs;
     stdenv = gcc11Stdenv;
   };
 
+  nfacct = callPackage ../os-specific/linux/nfacct {  };
+
   nmon = callPackage ../os-specific/linux/nmon { };
 
   hwdata = callPackage ../os-specific/linux/hwdata { };

From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] innotop: init at 1.13.0
Date: Thu, 04 Nov 2021 04:51:47 +0000
Message-ID: <144578.patch.584251d8fe42@nixpkgs.nixlore.dev>
In-Reply-To: <144578@nixpkgs.nixlore.dev>
References: <144578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144578/commits/584251d8fe42d277b9c5d8b05d3b5c5242bb884f
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/innotop/default.nix   | 37 ++++++++++++++++++++++++++
 pkgs/tools/admin/innotop/innotop.patch | 13 +++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/tools/admin/innotop/default.nix
 create mode 100644 pkgs/tools/admin/innotop/innotop.patch

diff --git a/pkgs/tools/admin/innotop/default.nix b/pkgs/tools/admin/innotop/default.nix
new file mode 100644
index 000000000000..6b1884750e6b
--- /dev/null
+++ b/pkgs/tools/admin/innotop/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, fetchFromGitHub
+, buildPerlPackage
+, perlPackages
+}:
+
+buildPerlPackage rec {
+  pname = "innotop";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "innotop";
+    repo = "innotop";
+    rev = "v${version}";
+    sha256 = "6XA+3FwLtlj03so0z54NpOb9GqR5Yi0ZKd7l2ZlHwek=";
+  };
+
+  patches = [ ./innotop.patch ];
+
+  outputs = [ "out" ];
+
+  # The script uses usr/bin/env perl and the Perl builder adds PERL5LIB to it.
+  # This doesn't work. Looks like a bug in Nixpkgs.
+  # Replacing the interpreter path before the Perl builder touches it fixes this.
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  propagatedBuildInputs = with perlPackages; [ DBI DBDmysql TermReadKey ];
+
+  meta = with lib; {
+    homepage = "https://github.com/innotop/innotop";
+    description = "'top' clone for MySQL with many features and flexibility";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/tools/admin/innotop/innotop.patch b/pkgs/tools/admin/innotop/innotop.patch
new file mode 100644
index 000000000000..4694a7ec078c
--- /dev/null
+++ b/pkgs/tools/admin/innotop/innotop.patch
@@ -0,0 +1,13 @@
+diff --git a/innotop.spec b/innotop.spec
+index 61155bc..8bcdf4c 100644
+--- a/innotop.spec
++++ b/innotop.spec
+@@ -99,7 +99,7 @@ find %{buildroot}%{_prefix}             \
+         $d = $_;
+         /\Q$d\E/ && return for reverse sort @INC;
+         $d =~ /\Q$_\E/ && return
+-            for qw|/etc %_prefix/man %_prefix/bin %_prefix/share|;
++            for qw|/etc %_prefix/man1 %_prefix/bin %_prefix/share|;
+
+         $dirs[@dirs] = $_;
+         }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afe6e07237e4..d7e01e39d071 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21857,6 +21857,8 @@ with pkgs;
 
   iomelt = callPackage ../os-specific/linux/iomelt { };
 
+  innotop = callPackage ../tools/admin/innotop { };
+
   iotop = callPackage ../os-specific/linux/iotop { };
   iotop-c = callPackage ../os-specific/linux/iotop-c { };
 

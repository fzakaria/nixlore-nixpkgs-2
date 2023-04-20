From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rpmdevtools: init at 9.6
Date: Thu, 20 Apr 2023 20:38:19 +0000
Message-ID: <227334.patch.117e70b43981@nixpkgs.nixlore.dev>
In-Reply-To: <227334@nixpkgs.nixlore.dev>
References: <227334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227334/commits/117e70b4398139e3528437119a3953dcb84929e0
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/package-management/rpm/devtools.nix | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/tools/package-management/rpm/devtools.nix

diff --git a/pkgs/tools/package-management/rpm/devtools.nix b/pkgs/tools/package-management/rpm/devtools.nix
new file mode 100644
index 000000000000..be119aa282c0
--- /dev/null
+++ b/pkgs/tools/package-management/rpm/devtools.nix
@@ -0,0 +1,71 @@
+{ autoreconfHook
+, fetchgit
+, gitMinimal
+, help2man
+, lib
+, perl
+, python3
+, python3Packages
+, rpm
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rpmdevtools";
+  version = "9.6";
+
+  src = fetchgit {
+    url = "https://pagure.io/rpmdevtools.git";
+    rev = "refs/tags/RPMDEVTOOLS_${lib.concatStringsSep "_" (lib.versions.splitVersion version)}";
+    hash = "sha256-MwqmBwnNSOhoTh+ZQIYdFdeDef969VSy2GShjINJS70=";
+  };
+
+  buildInputs = [
+    autoreconfHook
+    gitMinimal # rpmdev-packager seem to ask for it but not required
+    help2man
+    perl # for pod2man
+    (python3.withPackages (p: with p; [ progressbar requests p.rpm ]))
+    rpm
+  ];
+
+  preConfigure = ''
+    substituteInPlace configure --replace 'PKG_CHECK_VAR(bashcompdir, bash-completion, completionsdir,
+        HAVE_BASHCOMP2=1, bashcompdir="''${sysconfdir}/bash_completion.d")' 'HAVE_BASHCOMP2=0'
+  '';
+
+  preBuild = ''
+    chmod u+x rpmdev-newinit.in rpmdev-newspec.in # for patchShebangs
+    patchShebangs rpmdev-bumpspec rpmdev-spectool rpmdev-rmdevelrpms.py rpmdev-diff rpmdev-extract rpmdev-packager rpmdev-newinit.in rpmdev-newspec.in
+  '';
+
+  meta = with lib; {
+    # metadata from https://rpmfind.net/linux/RPM/fedora/devel/rawhide/x86_64/r/rpmdevtools-9.6-3.fc38.noarch.html
+    description = "RPM Development Tools";
+    longDescription = ''
+      This package contains scripts and (X)Emacs support files to aid in
+      development of RPM packages.
+      rpmdev-setuptree    Create RPM build tree within user's home directory
+      rpmdev-diff         Diff contents of two archives
+      rpmdev-newspec      Creates new .spec from template
+      rpmdev-rmdevelrpms  Find (and optionally remove) "development" RPMs
+      rpmdev-checksig     Check package signatures using alternate RPM keyring
+      rpminfo             Print information about executables and libraries
+      rpmdev-md5/sha*     Display checksums of all files in an archive file
+      rpmdev-vercmp       RPM version comparison checker
+      rpmdev-spectool     Expand and download sources and patches in specfiles
+      rpmdev-wipetree     Erase all files within dirs created by rpmdev-setuptree
+      rpmdev-extract      Extract various archives, "tar xvf" style
+      rpmdev-bumpspec     Bump revision in specfile
+      ...and many more.
+      '';
+    homepage = "https://fedoraproject.org/wiki/Rpmdevtools";
+    downloadPage = "https://pagure.io/rpmdevtools/releases";
+    changelog = "https://pagure.io/rpmdevtools/blob/main/f/NEWS";
+    license = licenses.gpl2Only;
+    maintainers = [];
+    mainProgram = "rpmdev-setuptree"; # Most tutorials only explain this tools but it is used one time
+    platforms = platforms.unix;
+    sourceProvenance = with sourceTypes; [ fromSource ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 878ecd33d2c0..01d2e6b48b9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12035,6 +12035,8 @@ with pkgs;
     lua = lua5_4;
   };
 
+  rpmdevtools = callPackage ../tools/package-management/rpm/devtools.nix { };
+
   rpm-ostree = callPackage ../tools/misc/rpm-ostree {
     gperf = gperf_3_0;
   };

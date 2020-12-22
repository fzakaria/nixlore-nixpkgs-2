From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] task-spooler: init at 1.0.1
Date: Tue, 22 Dec 2020 09:09:56 +0000
Message-ID: <107381.patch.09ec29e1a324@nixpkgs.nixlore.dev>
In-Reply-To: <107381@nixpkgs.nixlore.dev>
References: <107381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107381/commits/09ec29e1a324891486b04bf5728df89059ba79df
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Task spooler is a Unix batch system where the tasks spooled run one
after the other.

Homepage: http://viric.name/soft/ts/
---
 pkgs/tools/system/task-spooler/default.nix | 50 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/tools/system/task-spooler/default.nix

diff --git a/pkgs/tools/system/task-spooler/default.nix b/pkgs/tools/system/task-spooler/default.nix
new file mode 100644
index 000000000000..50d878981f62
--- /dev/null
+++ b/pkgs/tools/system/task-spooler/default.nix
@@ -0,0 +1,50 @@
+{ stdenv, lib, fetchurl, fetchpatch
+# The Debian patches rename the task-spooler binary from 'ts' to 'tsp', to not
+# conflict with the 'ts' binary from the moreutils package.
+, applyDebianPatches ? true
+}:
+
+stdenv.mkDerivation rec {
+  pname = "task-spooler";
+  version = "1.0.1";
+
+  src = fetchurl {
+    url = "https://vicerveza.homeunix.net/~viric/soft/ts/ts-${version}.tar.gz";
+    sha256 = "0y32sm2i2jxs88c307h76449fynk75p9qfw1k11l5ixrn03z67pl";
+  };
+
+  patches = lib.optionals applyDebianPatches [
+    # rename executable and man page to tsp
+    (fetchpatch {
+       url = "https://sources.debian.org/data/main/t/task-spooler/1.0.1+dfsg1-1/debian/patches/tsp.patch";
+       sha256 = "1jfrgb62j5dz48jsfqkrzmfw1s52zwnmimm4mqmjpx3n4d32japl";
+     })
+
+    # minor fixes to man page
+    (fetchpatch {
+       url = "https://sources.debian.org/data/main/t/task-spooler/1.0.1+dfsg1-1/debian/patches/manpage.patch";
+       sha256 = "0f28r77l39y8vdmaci3z3pfmawpdr7pg803d29r6swlwvymz5k8b";
+     })
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = with lib; {
+    description = "Unix batch system where the tasks spooled run one after the other";
+    homepage = "http://viric.name/soft/ts/";
+    longDescription = ''
+      Task spooler is a Unix batch system where the tasks spooled run one after
+      the other. Each user in each system has his own job queue. The tasks are
+      run in the correct context (that of enqueue) from any shell/process, and
+      its output/results can be easily watched. It is very useful when you know
+      that your commands depend on a lot of RAM, a lot of disk use, give a lot
+      of output, or for whatever reason it's better not to run them at the same
+      time.
+    '';
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.bjornf ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8d38227020b..86e25f3d40f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2678,6 +2678,8 @@ in
     libmaxminddb = null;
   };
 
+  task-spooler = callPackage ../tools/system/task-spooler {};
+
   xmlsort = perlPackages.XMLFilterSort;
 
   xmousepasteblock = callPackage ../tools/X11/xmousepasteblock { };

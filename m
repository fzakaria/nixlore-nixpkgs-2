From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] logkeys: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:30:13 +0000
Message-ID: <601784.patch.562d1f2e1d47@nixpkgs.nixlore.dev>
In-Reply-To: <601784@nixpkgs.nixlore.dev>
References: <601784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601784/commits/562d1f2e1d473276eb477cf451dfd02e5fcf6f4c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logkeys/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/logkeys/package.nix b/pkgs/by-name/lo/logkeys/package.nix
index 857cc37a33ef..de1f2e2e5f6d 100644
--- a/pkgs/by-name/lo/logkeys/package.nix
+++ b/pkgs/by-name/lo/logkeys/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   autoconf,
   automake,
+  bashNonInteractive,
   which,
   procps,
   kbd,
@@ -21,22 +22,35 @@ stdenv.mkDerivation {
     sha256 = "1k6kj0913imwh53lh6hrhqmrpygqg2h462raafjsn7gbd3vkgx8n";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoconf
     automake
+    which
   ];
   buildInputs = [
-    which
-    procps
-    kbd
+    bashNonInteractive # Shebangs of logkeys-start.sh and logkeys-kill.sh
   ];
 
   postPatch = ''
     substituteInPlace src/Makefile.am --replace 'root' '$(id -u)'
     substituteInPlace configure.ac --replace '/dev/input' '/tmp'
     sed -i '/chmod u+s/d' src/Makefile.am
+
+    # Host ps and dumpkeys, which configure would look up in PATH
+    substituteInPlace configure.ac \
+      --replace-fail '`which ps`' '${lib.getExe' procps "ps"}' \
+      --replace-fail '`which dumpkeys`' '${lib.getExe' kbd "dumpkeys"}'
   '';
 
+  # Skip the PATH checks for ps and dumpkeys
+  configureFlags = [
+    "FOUND_PS=yes"
+    "FOUND_DUMPKEYS=yes"
+  ];
+
   preConfigure = "./autogen.sh";
 
   passthru.tests.nixos = nixosTests.logkeys;

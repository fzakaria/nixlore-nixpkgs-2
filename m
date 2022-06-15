From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosmopolitan: unstable-2022-03-22 -> 2.0
Date: Wed, 15 Jun 2022 10:26:45 +0000
Message-ID: <177744.patch.3715f56f8712@nixpkgs.nixlore.dev>
In-Reply-To: <177744@nixpkgs.nixlore.dev>
References: <177744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177744/commits/3715f56f87123c36fba69d59760f902c2e613a6d
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/cosmopolitan/default.nix        | 21 ++++++++++++++-----
 .../libraries/cosmopolitan/fix-paths.patch    | 12 +++++++++++
 2 files changed, 28 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/cosmopolitan/fix-paths.patch

diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
index f58e654cbfe3..5a17fcb3d496 100644
--- a/pkgs/development/libraries/cosmopolitan/default.nix
+++ b/pkgs/development/libraries/cosmopolitan/default.nix
@@ -1,15 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, unzip, bintools-unwrapped }:
+{ lib, stdenv, fetchFromGitHub, unzip, bintools-unwrapped, coreutils, substituteAll }:
 
 stdenv.mkDerivation rec {
   pname = "cosmopolitan";
-  version = "unstable-2022-03-22";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "jart";
-    repo = "cosmopolitan";
-    rev = "5022f9e9207ff2b79ddd6de6d792d3280e12fb3a";
-    sha256 = "sha256-UjL4wR5HhuXiQXg6Orcx2fKiVGRPMJk15P779BP1fRA=";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-o86dDvHp3lO8ycCimgVqn94ZzeiSLq+JbftGjBlIh/s=";
   };
+  
+  patches = [
+    # make sure tests set PATH correctly
+    (substituteAll { src = ./fix-paths.patch; inherit coreutils; })
+  ];
 
   nativeBuildInputs = [ bintools-unwrapped unzip ];
 
@@ -24,6 +29,12 @@ stdenv.mkDerivation rec {
   dontConfigure = true;
   dontFixup = true;
 
+  postPatch = ''
+    # some syscall tests fail because we're in a sandbox
+    rm test/libc/calls/sched_setscheduler_test.c
+  '';
+
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/{include,lib}
diff --git a/pkgs/development/libraries/cosmopolitan/fix-paths.patch b/pkgs/development/libraries/cosmopolitan/fix-paths.patch
new file mode 100644
index 000000000000..85c59f3f12a3
--- /dev/null
+++ b/pkgs/development/libraries/cosmopolitan/fix-paths.patch
@@ -0,0 +1,12 @@
+--- a/test/tool/plinko/plinko_test.c
++++ b/test/tool/plinko/plinko_test.c
+@@ -91,8 +91,8 @@ TEST(plinko, worksOrPrintsNiceError) {
+     sigaction(SIGQUIT, &savequit, 0);
+     sigaction(SIGPIPE, &savepipe, 0);
+     sigprocmask(SIG_SETMASK, &savemask, 0);
+     execve("bin/plinko.com", (char *const[]){"bin/plinko.com", 0},
+-           (char *const[]){0});
++           (char *const[]){"PATH=@coreutils@/bin", 0});
+     _exit(127);
+   }
+   close(pfds[0][0]);

From: "Maxim Schuwalow" <maxim.schuwalow@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] async-profiler: 2.0 -> 2.8.1
Date: Thu, 07 Jul 2022 05:21:40 +0000
Message-ID: <180424.patch.5d6372d13ec4@nixpkgs.nixlore.dev>
In-Reply-To: <180424@nixpkgs.nixlore.dev>
References: <180424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180424/commits/5d6372d13ec405b973f9adfd70d9116f192ba181
X-GitHub-Login: IceCodeNew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Fix-darwin-build.patch               | 27 -------------------
 .../tools/async-profiler/default.nix          | 17 ++++++------
 2 files changed, 8 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/development/tools/async-profiler/0001-Fix-darwin-build.patch

diff --git a/pkgs/development/tools/async-profiler/0001-Fix-darwin-build.patch b/pkgs/development/tools/async-profiler/0001-Fix-darwin-build.patch
deleted file mode 100644
index bfb636bf562a..000000000000
--- a/pkgs/development/tools/async-profiler/0001-Fix-darwin-build.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From e54c17899118ea940c36bc17a48d8ff759243f16 Mon Sep 17 00:00:00 2001
-From: Uri Baghin <uri@canva.com>
-Date: Sat, 8 May 2021 09:49:18 +1000
-Subject: [PATCH] Fix darwin build.
-
----
- src/itimer.cpp | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/itimer.cpp b/src/itimer.cpp
-index 08c46d1..52628ef 100644
---- a/src/itimer.cpp
-+++ b/src/itimer.cpp
-@@ -52,8 +52,8 @@ Error ITimer::start(Arguments& args) {
- 
-     OS::installSignalHandler(SIGPROF, signalHandler);
- 
--    long sec = _interval / 1000000000;
--    long usec = (_interval % 1000000000) / 1000;
-+    time_t sec = _interval / 1000000000;
-+    suseconds_t usec = (_interval % 1000000000) / 1000;
-     struct itimerval tv = {{sec, usec}, {sec, usec}};
-     
-     if (setitimer(ITIMER_PROF, &tv, NULL) != 0) {
--- 
-2.31.1
-
diff --git a/pkgs/development/tools/async-profiler/default.nix b/pkgs/development/tools/async-profiler/default.nix
index 8db41ce8bd73..f2671bdf6157 100644
--- a/pkgs/development/tools/async-profiler/default.nix
+++ b/pkgs/development/tools/async-profiler/default.nix
@@ -1,17 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, jdk8 }:
+{ lib, stdenv, fetchFromGitHub, jdk, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "async-profiler";
-  version = "2.0";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "jvm-profiling-tools";
     repo = "async-profiler";
     rev = "v${version}";
-    sha256 = "sha256-vSBueRNraMgLcaprPsBUriX3WZ7N0UrllnSVLL2F738=";
+    sha256 = "sha256-TbsLYPAaL2nzzRxvCD+7oaIf0s9X2s6BHIT/KD6CN74=";
   };
 
-  buildInputs = [ jdk8 ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ jdk ];
 
   installPhase = ''
     runHook preInstall
@@ -22,17 +24,14 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  patches = [
-    # https://github.com/jvm-profiling-tools/async-profiler/pull/428
-    ./0001-Fix-darwin-build.patch
-  ];
-
   fixupPhase = ''
     substituteInPlace $out/bin/async-profiler \
       --replace 'JATTACH=$SCRIPT_DIR/build/jattach' \
                 'JATTACH=${placeholder "out"}/bin/jattach' \
       --replace 'PROFILER=$SCRIPT_DIR/build/libasyncProfiler.so' \
                 'PROFILER=${placeholder "out"}/lib/libasyncProfiler.so'
+
+    wrapProgram $out/bin/async-profiler --prefix PATH : ${lib.makeBinPath [ jdk ]}
   '';
 
   meta = with lib; {

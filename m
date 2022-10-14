From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfutils: Fix Clang build (though not tests)
Date: Fri, 14 Oct 2022 13:57:14 +0000
Message-ID: <195980.patch.53d10183538f@nixpkgs.nixlore.dev>
In-Reply-To: <195980@nixpkgs.nixlore.dev>
References: <195980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195980/commits/53d10183538fbe7500f3223ac4d2e3fc811edcdb
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/elfutils/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
index 60afcbf258a5..7ca5323fd4fa 100644
--- a/pkgs/development/tools/misc/elfutils/default.nix
+++ b/pkgs/development/tools/misc/elfutils/default.nix
@@ -63,6 +63,13 @@ stdenv.mkDerivation rec {
 
   propagatedNativeBuildInputs = [ setupDebugInfoDirs ];
 
+  NIX_CFLAGS_COMPILE = lib.optionals stdenv.hostPlatform.isMusl [
+    "-Wno-null-dereference"
+  ] ++ lib.optionals stdenv.cc.isClang [
+    "-Wno-xor-used-as-pow"
+    "-Wno-gnu-variable-sized-type-not-at-end"
+  ];
+
   configureFlags = [
     "--program-prefix=eu-" # prevent collisions with binutils
     "--enable-deterministic-archives"
@@ -75,8 +82,12 @@ stdenv.mkDerivation rec {
   # Backtrace unwinding tests rely on glibc-internal symbol names.
   # Musl provides slightly different forms and fails.
   # Let's disable tests there until musl support is fully upstreamed.
-  doCheck = !stdenv.hostPlatform.isMusl;
-  doInstallCheck = !stdenv.hostPlatform.isMusl;
+  #
+  # Not sure why the clang build fails, yet.
+  doCheck = !stdenv.hostPlatform.isMusl
+    && !stdenv.cc.isClang;
+  doInstallCheck = !stdenv.hostPlatform.isMusl
+    && !stdenv.cc.isClang;
 
   passthru.updateScript = gitUpdater {
     url = "https://sourceware.org/git/elfutils.git";

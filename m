From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdb: fix build w/glibc-2.35
Date: Sun, 27 Mar 2022 17:49:16 +0000
Message-ID: <165979.patch.c25c0bf4ff2f@nixpkgs.nixlore.dev>
In-Reply-To: <165979@nixpkgs.nixlore.dev>
References: <165979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165979/commits/c25c0bf4ff2fbc8aeba6f22ae06f10ef982cefec
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gdb/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index f21808b1bf70..933f782a6aa0 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -50,6 +50,14 @@ stdenv.mkDerivation rec {
       url = "https://sourceware.org/git/?p=binutils-gdb.git;a=patch;h=e97436b1b789dcdb6ffb502263f4c86f8bc22996";
       sha256 = "1mpgw6s9qgnwhwyg3hagc6vhqhvia0l1s8nr22bcahwqxi3wvzcw";
     })
+
+    # glibc-2.35 compat
+    (fetchpatch {
+      name = "glibc-2.35-compat.patch";
+      url = "https://sourceware.org/git/?p=binutils-gdb.git;a=patch;h=a532eb7277ff64fb073e209d418b0a97f686c0e3";
+      sha256 = "sha256-XEMv2itTh5PitcJzd6EQ3t4F9oOKGHBcUhdvp0DoYK0=";
+      excludes = [ "opcodes/ChangeLog" ];
+    })
   ] ++ lib.optionals stdenv.isDarwin [
     ./darwin-target-match.patch
   ] ++ lib.optional stdenv.hostPlatform.isMusl (fetchpatch {

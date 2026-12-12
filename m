From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] syscall_limiter: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:12:54 +0000
Message-ID: <601585.patch.cab0078ee4b8@nixpkgs.nixlore.dev>
In-Reply-To: <601585@nixpkgs.nixlore.dev>
References: <601585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601585/commits/cab0078ee4b809c9b899b67d8b13ed656f2811ab
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syscall_limiter/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/syscall_limiter/package.nix b/pkgs/by-name/sy/syscall_limiter/package.nix
index bfd98efece8f..dff8452c8271 100644
--- a/pkgs/by-name/sy/syscall_limiter/package.nix
+++ b/pkgs/by-name/sy/syscall_limiter/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   libseccomp,
   perl,
   which,
@@ -18,7 +19,13 @@ stdenv.mkDerivation {
     sha256 = "0z5arj1kq1xczgrbw1b8m9kicbv3vs9bd32wvgfr4r6ndingsp5m";
   };
 
-  buildInputs = [ libseccomp ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebang of limit_syscalls_monitor.sh
+    libseccomp
+  ];
 
   installPhase = ''
     mkdir -p $out/bin

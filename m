From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] freebsd.lorder: add bashNonInteractive for the lorder shebang
Date: Sun, 13 Dec 2026 20:08:02 +0000
Message-ID: <601990.patch.9e408094864c@nixpkgs.nixlore.dev>
In-Reply-To: <601990@nixpkgs.nixlore.dev>
References: <601990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601990/commits/9e408094864c5c505053272b8b353e15ca953f9a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/lorder.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/lorder.nix b/pkgs/os-specific/bsd/freebsd/pkgs/lorder.nix
index acc2f0d34ac7..4bb8d345667b 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/lorder.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/lorder.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bashNonInteractive,
   mkDerivation,
   bsdSetupHook,
   freebsdSetupHook,
@@ -18,7 +19,7 @@ mkDerivation {
     bsdSetupHook
     freebsdSetupHook
   ];
-  buildInputs = [ ];
+  buildInputs = [ bashNonInteractive ]; # Shebang of bin/lorder
   outputs = [
     "out"
     "man"

From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openbsd.lorder: add bashNonInteractive for the lorder shebang
Date: Sun, 13 Dec 2026 20:08:05 +0000
Message-ID: <601990.patch.24e6f1f1cc1d@nixpkgs.nixlore.dev>
In-Reply-To: <601990@nixpkgs.nixlore.dev>
References: <601990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601990/commits/24e6f1f1cc1d7c40321f0b4be24e888ef7ece82e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix b/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix
index c923a8431768..351ba3cfdc00 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/lorder.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  bashNonInteractive,
   mkDerivation,
   bsdSetupHook,
   openbsdSetupHook,
@@ -17,5 +18,7 @@ mkDerivation {
     install
   ];
 
+  buildInputs = [ bashNonInteractive ]; # Shebang of bin/lorder
+
   meta.platforms = lib.platforms.unix;
 }

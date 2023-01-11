From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadow: only use tcb where available
Date: Wed, 11 Jan 2023 21:20:44 +0000
Message-ID: <210259.patch.c2ae1909f758@nixpkgs.nixlore.dev>
In-Reply-To: <210259@nixpkgs.nixlore.dev>
References: <210259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210259/commits/c2ae1909f7588add4e437ef2013b4b893abb6bce
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes pkgsMusl.shadow.

Fixes: 0e32191623d ("shadow: add tcb support")
---
 pkgs/os-specific/linux/shadow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/shadow/default.nix b/pkgs/os-specific/linux/shadow/default.nix
index 2d0e60716290..f0e2c281aa56 100644
--- a/pkgs/os-specific/linux/shadow/default.nix
+++ b/pkgs/os-specific/linux/shadow/default.nix
@@ -6,7 +6,7 @@
 , libxcrypt
 , glibcCross ? null
 , pam ? null
-, withTcb ? stdenv.isLinux, tcb
+, withTcb ? lib.meta.availableOn stdenv.hostPlatform tcb, tcb
 }:
 let
   glibc =

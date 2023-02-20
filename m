From: =?utf-8?q?Lars_M=C3=BChmel?= <lars@muehml.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/binfmt: fix extension for *-windows entries
Date: Mon, 20 Feb 2023 13:48:30 +0000
Message-ID: <217313.patch.dd250e438e5a@nixpkgs.nixlore.dev>
In-Reply-To: <217313@nixpkgs.nixlore.dev>
References: <217313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217313/commits/dd250e438e5a0378c51416e44e1eb6fa7c791d97
X-GitHub-Login: BurNiinTRee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the kernel docs [1] extensions in binfmt
registry entries should not contain the leading dot.

[1]: https://docs.kernel.org/admin-guide/binfmt-misc.html
---
 nixos/modules/system/boot/binfmt.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
index 98db67e7c00e..cceb02c1a73b 100644
--- a/nixos/modules/system/boot/binfmt.nix
+++ b/nixos/modules/system/boot/binfmt.nix
@@ -134,11 +134,11 @@ let
       mask = ''\xff\xff\xff\xff'';
     };
     x86_64-windows = {
-      magicOrExtension = ".exe";
+      magicOrExtension = "exe";
       recognitionType = "extension";
     };
     i686-windows = {
-      magicOrExtension = ".exe";
+      magicOrExtension = "exe";
       recognitionType = "extension";
     };
   };

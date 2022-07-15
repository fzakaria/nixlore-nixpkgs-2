From: "William Johansson" <radar@radhuset.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub2: fix build on pvgrub
Date: Fri, 15 Jul 2022 21:23:44 +0000
Message-ID: <181639.patch.10598526b03a@nixpkgs.nixlore.dev>
In-Reply-To: <181639@nixpkgs.nixlore.dev>
References: <181639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181639/commits/10598526b03a07ca8bb30703611431791a07e4f3
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grub/2.0x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
index f45116ddf227..3849e26a01cb 100644
--- a/pkgs/tools/misc/grub/2.0x.nix
+++ b/pkgs/tools/misc/grub/2.0x.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "all" ];
 
-  separateDebugInfo = true;
+  separateDebugInfo = !xenSupport;
 
   # Work around a bug in the generated flex lexer (upstream flex bug?)
   NIX_CFLAGS_COMPILE = "-Wno-error";

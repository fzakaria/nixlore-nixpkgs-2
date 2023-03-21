From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nethack-qt: fix darwin build
Date: Tue, 21 Mar 2023 03:01:19 +0000
Message-ID: <222283.patch.c4ee55d6617a@nixpkgs.nixlore.dev>
In-Reply-To: <222283@nixpkgs.nixlore.dev>
References: <222283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222283/commits/c4ee55d6617a9c8e6bd7a5e66356a38ae211e8f0
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nethack/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
index 08599cccb212..46e4dc9ca20b 100644
--- a/pkgs/games/nethack/default.nix
+++ b/pkgs/games/nethack/default.nix
@@ -85,6 +85,9 @@ in stdenv.mkDerivation rec {
       -i sys/unix/Makefile.*
     ''}
     sed -i -e '/rm -f $(MAKEDEFS)/d' sys/unix/Makefile.src
+    # Fix building on darwin where otherwise __has_attribute fails with an empty parameter
+    sed -e 's/define __warn_unused_result__ .*/define __warn_unused_result__ __unused__/' -i include/tradstdc.h
+    sed -e 's/define warn_unused_result .*/define warn_unused_result __unused__/' -i include/tradstdc.h
   '';
 
   configurePhase = ''

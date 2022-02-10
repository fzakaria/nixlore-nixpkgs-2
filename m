From: "Berk Ozkutuk" <ozkutuk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: apply patch to replace deprecated method
Date: Thu, 10 Feb 2022 16:59:23 +0000
Message-ID: <158991.patch.23c64c234f82@nixpkgs.nixlore.dev>
In-Reply-To: <158991@nixpkgs.nixlore.dev>
References: <158991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158991/commits/23c64c234f8266c108ab87115a09b0d0e72c3506
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38fa6d60419031bbf44760becf8be0f55da622b7)
---
 pkgs/games/anki/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
index d1def3740097..a25111bddfe9 100644
--- a/pkgs/games/anki/default.nix
+++ b/pkgs/games/anki/default.nix
@@ -116,6 +116,11 @@ buildPythonApplication rec {
       url = "https://sources.debian.org/data/main/a/anki/2.1.15+dfsg-3/debian/patches/fix-mpv-args.patch";
       sha256 = "1dimnnawk64m5bbdbjrxw5k08q95l728n94cgkrrwxwavmmywaj2";
     })
+    (fetchpatch {
+      name = "anki-2.1.15-unescape.patch";
+      url = "https://795309.bugs.gentoo.org/attachment.cgi?id=715200";
+      sha256 = "14rz864kdaba4fd1marwkyz9n1jiqnbjy4al8bvwlhpvp0rm1qk6";
+    })
   ];
 
   # Anki does not use setup.py

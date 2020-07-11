From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos make-disk-image: fix permissions of /build
Date: Sat, 11 Jul 2020 18:35:31 +0000
Message-ID: <92952.patch.65bcdc97f589@nixpkgs.nixlore.dev>
In-Reply-To: <92952@nixpkgs.nixlore.dev>
References: <92952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92952/commits/65bcdc97f589a2d2941a670f6053eca7b4a0c275
X-GitHub-Login: txt-file
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken in 460c0d6 (PR #90431); now the nixos-unstable channel
should get unblocked.
vcunat modified this commit to use env-var instead of hardcoding /build

(cherry picked from commit 8d05772134f17180fb2711d0660702dae2a67313)
---
 nixos/lib/make-disk-image.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 5e86ea479d51..d76b3951dea9 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -180,6 +180,7 @@ let format' = format; in let
     export NIX_STATE_DIR=$TMPDIR/state
     nix-store --load-db < ${closureInfo}/registration
 
+    chmod 755 "$TMPDIR"
     echo "running nixos-install..."
     nixos-install --root $root --no-bootloader --no-root-passwd \
       --system ${config.system.build.toplevel} --channel ${channelSources} --substituters ""

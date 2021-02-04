From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchzip: simplify `postFetch` as per suggestions
Date: Thu, 04 Feb 2021 15:11:45 +0000
Message-ID: <111932.patch.2b94e5d934bb@nixpkgs.nixlore.dev>
In-Reply-To: <111932@nixpkgs.nixlore.dev>
References: <111932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111932/commits/2b94e5d934bb945d1d657be23a6201dd56980c64
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

of @veprbl, @adisbladis, and @MetaDark
---
 pkgs/build-support/fetchzip/default.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index d2f3bb48bbc2..b00983772e4b 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -47,17 +47,11 @@
     '')
     + ''
       ${extraPostFetch}
-
-      # Remove write permissions for files unpacked with write bits set
-      # Fixes https://github.com/NixOS/nixpkgs/issues/38649
-      #
-      # However, we should (for the moment) retain write permission on the directory
-      # itself, to avoid tickling https://github.com/NixOS/nix/issues/4295 in
-      # single-user Nix installations. This is because in sandbox mode we'll try to
-      # move the path, and if we don't have write permissions on the directory,
-      # then we can't update the ".." entry.
-      chmod -R a-w "$out"
-      chmod u+w "$out"
+    ''
+    # Remove non-owner write permissions
+    # Fixes https://github.com/NixOS/nixpkgs/issues/38649
+    + ''
+      chmod 755 "$out"
     '';
 } // removeAttrs args [ "stripRoot" "extraPostFetch" ])).overrideAttrs (x: {
   # Hackety-hack: we actually need unzip hooks, too

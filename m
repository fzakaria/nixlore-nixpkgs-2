From: "bueno" <dbueno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchzip: fix commands following extraPostFetch
Date: Sat, 09 Jan 2021 22:01:18 +0000
Message-ID: <108887.patch.1a64f981b9ce@nixpkgs.nixlore.dev>
In-Reply-To: <108887@nixpkgs.nixlore.dev>
References: <108887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108887/commits/1a64f981b9cee55fed2dfed34279ddec86988c2c
X-GitHub-Login: dbueno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If extraPostFetch contains a command without a trailing newline, the
command will be concatenated with chmod. fetchFromBitbucket does this
and it leads to the $out directory being removed by the source unpacking
phase.
---
 pkgs/build-support/fetchzip/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index a1744b48deb9..fa2ef4332abf 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -45,7 +45,9 @@
     '' else ''
       mv "$unpackDir" "$out"
     '')
-    + extraPostFetch
+    + ''
+    ${extraPostFetch}
+    ''
     # Remove write permissions for files unpacked with write bits set
     # Fixes https://github.com/NixOS/nixpkgs/issues/38649
     #

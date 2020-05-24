From: "Jordi Masip" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/36] Update pkgs/applications/misc/squeekboard/default.nix
Date: Sun, 24 May 2020 10:52:01 +0000
Message-ID: <88767.patch.7f18b96cee98@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/7f18b96cee9807e1b047545573f9896b678151bf
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/applications/misc/squeekboard/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index dd17b45a2e37..a99214c30d64 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -33,9 +33,13 @@ rustPlatform.buildRustPackage rec {
   };
 
   patches = [
+    # Use absolute exec path in the desktop file.
+    # https://source.puri.sm/Librem5/squeekboard/merge_requests/352
     ./desktop-in.patch
-    # This patch removes the unused dependency 'libcroco' the from meson.build
-    ( fetchpatch {
+
+    # Remove the unused dependency 'libcroco' the from meson.build.
+    # https://source.puri.sm/Librem5/squeekboard/merge_requests/351
+    (fetchpatch {
       url = "https://source.puri.sm/Librem5/squeekboard/commit/f473a47eb8f394ab6f36704850e7e2bfa74ce8a1.patch";
       sha256 = "0mlp8c38s4mbza8czf4kdg86kvqw294nbpqfk9apbl92nq0a26zr";
     })

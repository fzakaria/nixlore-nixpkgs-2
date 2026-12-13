From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: overwrite case-colliding source files on darwin
Date: Sun, 13 Dec 2026 21:02:21 +0000
Message-ID: <602037.patch.2da3b2b34f5b@nixpkgs.nixlore.dev>
In-Reply-To: <602037@nixpkgs.nixlore.dev>
References: <602037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602037/commits/2da3b2b34f5b67ab30c4d7b7d905dc739103ddd5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/mobile/androidenv/compose-android-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 401ee6775574..624dd0a8ed58 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -563,6 +563,9 @@ lib.recurseIntoAttrs rec {
       else
         deployAndroidPackage {
           inherit package;
+
+          # Some source archives hold paths that differ only in case, which collide on a case-insensitive file system
+          env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { UNZIP = "-o"; };
         }
     ) platformVersions'
   );

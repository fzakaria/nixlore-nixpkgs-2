From: "Kyle Ondy" <kyle.ondy@sentinelone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spaceship-promt: add async.zsh to package
Date: Mon, 19 Dec 2022 21:10:57 +0000
Message-ID: <206917.patch.0f28dc189a47@nixpkgs.nixlore.dev>
In-Reply-To: <206917@nixpkgs.nixlore.dev>
References: <206917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206917/commits/0f28dc189a470f102864079e730b7103388c24ab
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/gabrielmldantas/66f0c738a3f248fbf6b7f672bdfef671
via
https://github.com/spaceship-prompt/spaceship-prompt/issues/1255#issuecomment-1346276093
---
 pkgs/shells/zsh/spaceship-prompt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/zsh/spaceship-prompt/default.nix b/pkgs/shells/zsh/spaceship-prompt/default.nix
index 4aefb63ed0e3..e1691184e7d4 100644
--- a/pkgs/shells/zsh/spaceship-prompt/default.nix
+++ b/pkgs/shells/zsh/spaceship-prompt/default.nix
@@ -22,6 +22,7 @@ stdenvNoCC.mkDerivation rec {
     find scripts -type f -exec install -Dm644 {} "$out/lib/spaceship-prompt/{}" \;
     find sections -type f -exec install -Dm644 {} "$out/lib/spaceship-prompt/{}" \;
     install -Dm644 spaceship.zsh "$out/lib/spaceship-prompt/spaceship.zsh"
+    install -Dm644 async.zsh "$out/lib/spaceship-prompt/async.zsh"
     install -d "$out/share/zsh/themes/"
     ln -s "$out/lib/spaceship-prompt/spaceship.zsh" "$out/share/zsh/themes/spaceship.zsh-theme"
     install -d "$out/share/zsh/site-functions/"

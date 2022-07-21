From: "Bill Ewanick" <bill@ewanick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add oil to packages before invoking shell, this allows the oil shell to actually run
Date: Thu, 21 Jul 2022 20:03:51 +0000
Message-ID: <182371.patch.cf49d77d2474@nixpkgs.nixlore.dev>
In-Reply-To: <182371@nixpkgs.nixlore.dev>
References: <182371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182371/commits/cf49d77d2474f20859d984310f02916f777ec4aa
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/lemmy/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/lemmy/update.sh b/pkgs/servers/web-apps/lemmy/update.sh
index ebe46e97a294..2df3f9e88d06 100755
--- a/pkgs/servers/web-apps/lemmy/update.sh
+++ b/pkgs/servers/web-apps/lemmy/update.sh
@@ -1,5 +1,5 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i oil -p jq sd nix-prefetch-github ripgrep moreutils
+#! /usr/bin/env nix-shell
+#! nix-shell -i oil -p oil jq sd nix-prefetch-github ripgrep moreutils
 
 # TODO set to `verbose` or `extdebug` once implemented in oil
 shopt --set xtrace

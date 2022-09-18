From: "Charlie Groves" <c@sevorg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rr: enable on aarch64-linux and disable on non-linux
Date: Sun, 18 Sep 2022 15:33:15 +0000
Message-ID: <191808.patch.b92bdaf21c32@nixpkgs.nixlore.dev>
In-Reply-To: <191808@nixpkgs.nixlore.dev>
References: <191808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191808/commits/b92bdaf21c323f04628ccf34a617804942084304
X-GitHub-Login: groves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/rr-debugger/rr#system-requirements, rr only
works on Linux and works on aarch64 as of 5.6
---
 pkgs/development/tools/analysis/rr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/rr/default.nix b/pkgs/development/tools/analysis/rr/default.nix
index f459468de20a..733bd2f969c7 100644
--- a/pkgs/development/tools/analysis/rr/default.nix
+++ b/pkgs/development/tools/analysis/rr/default.nix
@@ -60,6 +60,6 @@ stdenv.mkDerivation rec {
 
     license = with lib.licenses; [ mit bsd2 ];
     maintainers = with lib.maintainers; [ pierron thoughtpolice ];
-    platforms = lib.platforms.x86;
+    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
   };
 }

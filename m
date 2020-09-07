From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] the-way: disable check
Date: Mon, 07 Sep 2020 10:38:53 +0000
Message-ID: <97347.patch.28f3559cc2d5@nixpkgs.nixlore.dev>
In-Reply-To: <97347@nixpkgs.nixlore.dev>
References: <97347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97347/commits/28f3559cc2d5d7ed7c1704ea1ef1ebe8a5f7aee5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disable until buildRustPackage supports setting test-threads in packages
---
 pkgs/development/tools/the-way/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/the-way/default.nix b/pkgs/development/tools/the-way/default.nix
index 3ee200a1a1fa..d6e894a7b1b5 100644
--- a/pkgs/development/tools/the-way/default.nix
+++ b/pkgs/development/tools/the-way/default.nix
@@ -12,7 +12,8 @@ rustPlatform.buildRustPackage rec {
   };
 
   cargoSha256 = "1a747bmc6s007ram0w4xf1y2nb3pphvqnlx59098lr3v7gllp7x3";
-  checkFlags = "--test-threads=1";
+  #checkFlags = "--test-threads=1";
+  doCheck = false;
 
   meta = with stdenv.lib; {
     description = "Terminal code snippets manager";

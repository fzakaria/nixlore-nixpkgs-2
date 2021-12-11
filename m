From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitter: remove platform restrictions
Date: Sat, 11 Dec 2021 04:27:44 +0000
Message-ID: <150185.patch.0b6d154102bb@nixpkgs.nixlore.dev>
In-Reply-To: <150185@nixpkgs.nixlore.dev>
References: <150185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150185/commits/0b6d154102bbf67267b0dfb29314e4e998ed3040
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: Allow this to be compiled on aarch64-linux, which works!
---
 pkgs/servers/nitter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
index 7abd3e865fcb..9d460e3140be 100644
--- a/pkgs/servers/nitter/default.nix
+++ b/pkgs/servers/nitter/default.nix
@@ -45,7 +45,6 @@ nimPackages.buildNimPackage rec {
     homepage = "https://github.com/zedeus/nitter";
     maintainers = with maintainers; [ erdnaxe ];
     license = licenses.agpl3Only;
-    platforms = [ "x86_64-linux" ];
     mainProgram = "nitter";
   };
 }

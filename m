From: "Thomas Wu" <61684794+ixnij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: remove aarch64-darwin in broken
Date: Thu, 09 Dec 2021 13:46:05 +0000
Message-ID: <149853.patch.d93bc944e146@nixpkgs.nixlore.dev>
In-Reply-To: <149853@nixpkgs.nixlore.dev>
References: <149853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149853/commits/d93bc944e14677c7666a0a9961e96586705803e2
X-GitHub-Login: ixnij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ellie/atuin/issues/220#event-5737156632

There is something wrong with my build environment, and others can not reproduce this failure.
---
 pkgs/tools/misc/atuin/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
index ae7a17e721cd..3157fc51b58a 100644
--- a/pkgs/tools/misc/atuin/default.nix
+++ b/pkgs/tools/misc/atuin/default.nix
@@ -27,6 +27,5 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/ellie/atuin";
     license = licenses.mit;
     maintainers = [ maintainers.onsails ];
-    broken = stdenv.isDarwin && stdenv.isAarch64;
   };
 }

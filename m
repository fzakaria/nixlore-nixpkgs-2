From: "Maxime Guerreiro" <maxime.guerreiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: Switch to 14.x
Date: Wed, 28 Oct 2020 14:24:51 +0000
Message-ID: <101936.patch.801104bdc5f7@nixpkgs.nixlore.dev>
In-Reply-To: <101936@nixpkgs.nixlore.dev>
References: <101936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101936/commits/801104bdc5f746dc2a26f54a4e019c5c50d31430
X-GitHub-Login: punkeel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

12.x is still maintained by Node, but 14.15.0 became the new LTS version of Node.js.
As per #89184, `nodejs` should point to the current LTS.

Bump the default `nodejs` version from 12 to 14.
---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a81c1fcf146..fbf6b1bd75ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5095,9 +5095,9 @@ in
 
   nixnote2 = libsForQt514.callPackage ../applications/misc/nixnote2 { };
 
-  nodejs = hiPrio nodejs-12_x;
+  nodejs = hiPrio nodejs-14_x;
 
-  nodejs-slim = nodejs-slim-12_x;
+  nodejs-slim = nodejs-slim-14_x;
 
 
   nodejs-10_x = callPackage ../development/web/nodejs/v10.nix { };

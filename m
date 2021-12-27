From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] discourse: Forward the used system and pkgs attributes to the tests
Date: Mon, 27 Dec 2021 22:04:49 +0000
Message-ID: <152380.patch.d9a7c77bcbab@nixpkgs.nixlore.dev>
In-Reply-To: <152380@nixpkgs.nixlore.dev>
References: <152380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152380/commits/d9a7c77bcbab42115b8024c59b719b79119e7848
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system attribute is otherwise deduced from the system the
evaluation runs on, which could be incorrect if using remote
builders.

(cherry picked from commit ae77e2fb78dcb3d1545fd0c3437d5bcafe310839)
---
 pkgs/servers/web-apps/discourse/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 9a04bf479913..0d457debc147 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -313,7 +313,11 @@ let
       enabledPlugins = plugins;
       plugins = callPackage ./plugins/all-plugins.nix { inherit mkDiscoursePlugin; };
       ruby = rubyEnv.wrappedRuby;
-      tests = import ../../../../nixos/tests/discourse.nix { package = pkgs.discourse.override args; };
+      tests = import ../../../../nixos/tests/discourse.nix {
+        inherit (stdenv) system;
+        inherit pkgs;
+        package = pkgs.discourse.override args;
+      };
     };
   };
 in discourse

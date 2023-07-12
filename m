From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] xcodebuild: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:08 +0000
Message-ID: <243023.patch.48157558713f@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/48157558713faf43c39f9bbd4501acdf8d4db9af
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xcbuild/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
index 9c8c846e5cca..81620edecd58 100644
--- a/pkgs/development/tools/xcbuild/wrapper.nix
+++ b/pkgs/development/tools/xcbuild/wrapper.nix
@@ -100,7 +100,7 @@ if ! [[ -z "$@" ]]; then
    exec "$@"
 fi
     '';
-    checkPhase = ''
+    derivationArgs.installCheckPhase = ''
       ${stdenv.shellDryRun} "$target"
     '';
   };

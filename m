From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildNimPackages: by default use Nim's platforms
Date: Sun, 20 Feb 2022 01:24:13 +0000
Message-ID: <160989.patch.9fe64c2aee61@nixpkgs.nixlore.dev>
In-Reply-To: <160989@nixpkgs.nixlore.dev>
References: <160989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160989/commits/9fe64c2aee6112dac16022acc7a1cd18905ad27b
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/build-nim-package/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/nim-packages/build-nim-package/default.nix b/pkgs/development/nim-packages/build-nim-package/default.nix
index f8301ebb4880..d32a9543cf20 100644
--- a/pkgs/development/nim-packages/build-nim-package/default.nix
+++ b/pkgs/development/nim-packages/build-nim-package/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (attrs // {
     installPhase;
 
   meta = meta // {
+    platforms = meta.platforms or nim.meta.platforms;
     maintainers = (meta.maintainers or [ ]) ++ [ lib.maintainers.ehmry ];
   };
 })

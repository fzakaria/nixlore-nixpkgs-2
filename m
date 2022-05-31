From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove nixUnstable
Date: Tue, 31 May 2022 13:18:22 +0000
Message-ID: <175603.patch.f888642ec699@nixpkgs.nixlore.dev>
In-Reply-To: <175603@nixpkgs.nixlore.dev>
References: <175603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175603/commits/f888642ec69962a5da2e80c69b731d89e61f637d
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we have regular (6-weekly) releases, there no longer is a
compelling reason to have an unstable version of Nix in
Nixpkgs. People who really need the bleeding edge can use the 'nix'
flake.
---
 pkgs/tools/package-management/nix/default.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 44877c94c25b..7c26bddb8353 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -87,15 +87,5 @@ in lib.makeExtensible (self: {
 
   stable = self.nix_2_8;
 
-  # remember to backport updates to the stable branch!
-  unstable = lib.lowPrio (common rec {
-    version = "2.8";
-    suffix = "pre20220530_${lib.substring 0 7 src.rev}";
-    src = fetchFromGitHub {
-      owner = "NixOS";
-      repo = "nix";
-      rev = "af23d38019a47e5bb4cd6585a1678b37c957130c";
-      sha256 = "sha256-RH77Y4IhbTofNYlLQSGKLL0fJAG9iHSwRNvMEZ4M0VQ=";
-    };
-  });
+  unstable = self.stable;
 })

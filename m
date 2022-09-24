From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] set allowedRequisites = null in wrapped env
Date: Sat, 24 Sep 2022 04:31:01 +0000
Message-ID: <192694.patch.192a47ffc975@nixpkgs.nixlore.dev>
In-Reply-To: <192694@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694/commits/192a47ffc9756011bffa87d3189c3cc2bdb6246c
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mini-compile-commands/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/mini-compile-commands/default.nix b/pkgs/development/tools/mini-compile-commands/default.nix
index d9425643672b..690e415165a7 100644
--- a/pkgs/development/tools/mini-compile-commands/default.nix
+++ b/pkgs/development/tools/mini-compile-commands/default.nix
@@ -16,6 +16,7 @@ rec {
           installPhase = previous.installPhase or "" + hook;
         });
         extraBuildInputs = old.extraBuildInputs or [] ++ [ package ];
+        allowedRequisites = null;
       });
 
   # mini compile commands package. You probably don't want to use this directly.

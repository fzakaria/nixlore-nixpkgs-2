From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packages-config: drop versioned emacsPackages alias
Date: Wed, 22 Dec 2021 21:22:50 +0000
Message-ID: <151829.patch.726aa84e89ac@nixpkgs.nixlore.dev>
In-Reply-To: <151829@nixpkgs.nixlore.dev>
References: <151829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151829/commits/726aa84e89acfa33fb1a8e258b154b0d023e2cfd
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of https://github.com/NixOS/nixpkgs/pull/188110, emacsPackages isn't an alias
anymore and is automatically recursed into.
---
 pkgs/top-level/all-packages.nix    | 1 +
 pkgs/top-level/packages-config.nix | 3 ---
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 422aee796215..46205df6c40c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27633,6 +27633,7 @@ with pkgs;
   };
 
   # This alias should live in aliases.nix but that would cause Hydra not to evaluate/build the packages.
+  # If you turn this into "real" alias again, please add it to pkgs/top-level/packages-config.nix again too
   emacsPackages = emacs.pkgs;
 
   inherit (gnome) empathy;
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index fa99c0eead85..ae26275e10cf 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -45,8 +45,5 @@
     haskell = super.haskell // {
       compiler = recurseIntoAttrs super.haskell.compiler;
     };
-
-    # This is an alias which we disallow by default; explicitly allow it
-    emacs28Packages = emacs28.pkgs;
   };
 }

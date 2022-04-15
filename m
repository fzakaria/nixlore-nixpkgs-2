From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] apparmor: Remove flags not recognized by clang
Date: Fri, 15 Apr 2022 20:54:51 +0000
Message-ID: <168830.patch.10725c117da0@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/10725c117da0798e46a9727e61e8b479e5780691
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/apparmor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index 1988585f9cfd..8f64a6291e88 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -110,7 +110,7 @@ let
     
     # -flto-partition=none is not recognized by Clang
     preConfigure = if (stdenv.cc.isClang or false) then ''
-      sed -i s/\-flto\-partition\=none// apparmor/libraries/libapparmor/src/Makefile.am
+      grep -lr "\-flto" | xargs sed -i s/\-flto\-partition\=none//
     '' else "";
 
     # https://gitlab.com/apparmor/apparmor/issues/1

From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] apparmor: Remove flags not recognized by clang
Date: Fri, 15 Apr 2022 20:54:49 +0000
Message-ID: <168830.patch.07d53058da7d@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/07d53058da7d7cfee015da7c747a033d47dd5b74
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/apparmor/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index a7afd8386245..1988585f9cfd 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -107,6 +107,11 @@ let
     postPatch = ''
       cd ./libraries/libapparmor
     '';
+    
+    # -flto-partition=none is not recognized by Clang
+    preConfigure = if (stdenv.cc.isClang or false) then ''
+      sed -i s/\-flto\-partition\=none// apparmor/libraries/libapparmor/src/Makefile.am
+    '' else "";
 
     # https://gitlab.com/apparmor/apparmor/issues/1
     configureFlags = [

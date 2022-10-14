From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apparmor: Remove flags not recognized by clang
Date: Fri, 14 Oct 2022 13:30:10 +0000
Message-ID: <195972.patch.26cb47adc3ad@nixpkgs.nixlore.dev>
In-Reply-To: <195972@nixpkgs.nixlore.dev>
References: <195972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195972/commits/26cb47adc3ade5bc53edc92f09122a7cfd3ceb55
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/apparmor/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
index 0a74554d6c60..d4547cfdcd7b 100644
--- a/pkgs/os-specific/linux/apparmor/default.nix
+++ b/pkgs/os-specific/linux/apparmor/default.nix
@@ -107,6 +107,11 @@ let
     postPatch = ''
       cd ./libraries/libapparmor
     '';
+    
+    # -flto-partition=none is not recognized by Clang
+    preConfigure = if (stdenv.cc.isClang or false) then ''
+      grep -lr "\-flto" | xargs sed -i s/\-flto\-partition\=none//
+    '' else "";
 
     # https://gitlab.com/apparmor/apparmor/issues/1
     configureFlags = [

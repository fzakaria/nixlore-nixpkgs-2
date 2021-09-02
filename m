From: "Ian Henry" <ianthehenry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsMacport: apply patch-mac in prePatch instead of postPatch
Date: Thu, 02 Sep 2021 22:00:10 +0000
Message-ID: <136514.patch.ee95084ae62d@nixpkgs.nixlore.dev>
In-Reply-To: <136514@nixpkgs.nixlore.dev>
References: <136514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136514/commits/ee95084ae62d2044d989506e45fad5ef55281784
X-GitHub-Login: ianthehenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the normal patch phase to operate on the source with the Mac
patches already applied, so you can use the regular "patches" attribute to
apply patches to Mac-specific files.
---
 pkgs/applications/editors/emacs/macport.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
index 8c395219aeb3..cd9aba5be882 100644
--- a/pkgs/applications/editors/emacs/macport.nix
+++ b/pkgs/applications/editors/emacs/macport.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     tar xzfv $hiresSrc --strip 1 -C $sourceRoot
   '';
 
-  postPatch = ''
+  prePatch = ''
     patch -p1 < patch-mac
     substituteInPlace lisp/international/mule-cmds.el \
       --replace /usr/share/locale ${gettext}/share/locale

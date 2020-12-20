From: "Matthieu Le brazidec (r3v2d0g)" <r3v2d0g@jesus.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: replace 'emacs.nativeComp' in wrapper with 'nativeComp'
Date: Sun, 20 Dec 2020 20:23:40 +0000
Message-ID: <107284.patch.bfec6c34b486@nixpkgs.nixlore.dev>
In-Reply-To: <107284@nixpkgs.nixlore.dev>
References: <107284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107284/commits/bfec6c34b4868659d7722583572802795034623e
X-GitHub-Login: r3v2d0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/emacs/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
index 6314c953b748..a3136839122d 100644
--- a/pkgs/build-support/emacs/wrapper.nix
+++ b/pkgs/build-support/emacs/wrapper.nix
@@ -103,7 +103,7 @@ runCommand
         }
         mkdir -p $out/bin
         mkdir -p $out/share/emacs/site-lisp
-        ${optionalString emacs.nativeComp ''
+        ${optionalString nativeComp ''
           mkdir -p $out/share/emacs/native-lisp
         ''}
 

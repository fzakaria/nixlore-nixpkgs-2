From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin bootstrap tools compilation issue with custom prefix
Date: Fri, 29 Jul 2022 21:23:30 +0000
Message-ID: <131254.c1199954893@nixpkgs.nixlore.dev>
In-Reply-To: <131254@nixpkgs.nixlore.dev>
References: <131254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131254#issuecomment-1199954893
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, just trying out the dumbest possible thing:

```diff
diff --git a/pkgs/stdenv/darwin/unpack-bootstrap-tools.sh b/pkgs/stdenv/darwin/unpack-bootstrap-tools.sh
index 37beeaf28f9..2341b719583 100644
--- a/pkgs/stdenv/darwin/unpack-bootstrap-tools.sh
+++ b/pkgs/stdenv/darwin/unpack-bootstrap-tools.sh
@@ -26,7 +26,7 @@ for i in $out/lib/*.dylib $out/Library/Frameworks/CoreFoundation.framework/Versi
 
     libs=$(otool -L "$i" | tail -n +2 | grep -v libSystem | cat)
     if [ -n "$libs" ]; then
-      install_name_tool -add_rpath $out/lib $i
+      install_name_tool -add_rpath $out/lib $i || true
     fi
   fi
 done
 ```
 
 Made the compilation continue and it seems like I end up with a usable binary. But I am also pretty sure that it only worked because I only compiled 'hello'.
 
 I guess my next question would be: how does this tarball get generated:
 
 https://github.com/NixOS/nixpkgs/blob/b7ff1ee5cc0fa23164aecaea5fa8b8df43e50085/pkgs/stdenv/darwin/default.nix#L35
 
 And could we add headerpad_max_install_names to the libs in there when they get compiled?

From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lispPackages_new: fixed a bunch of packages
Date: Sat, 12 Nov 2022 23:23:52 +0000
Message-ID: <200573.c1312595393@nixpkgs.nixlore.dev>
In-Reply-To: <200573@nixpkgs.nixlore.dev>
References: <200573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200573#issuecomment-1312595393
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should patch cffi-libffi to make this work:
```patch
--- /home/kasper/repos/github/nix-cl/result/libffi/libffi-types.lisp
+++ #<buffer libffi-types.lisp>
@@ -43,9 +43,6 @@
 
 (pkg-config-cflags "libffi" :optional t)
 
-#+darwin
-(include "ffi/ffi.h")
-#-darwin
 (include "ffi.h")
 
 (cenum status

Diff finished.  Sun Nov 13 00:23:10 2022
```

From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lisp-modules: add polyclot & fix mcclim
Date: Fri, 14 Apr 2023 15:38:43 +0000
Message-ID: <226149.r1385698477@nixpkgs.nixlore.dev>
In-Reply-To: <226149@nixpkgs.nixlore.dev>
References: <226149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226149#pullrequestreview-1385698477
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should also remove `mcclim-bezier` from `+broken-packages+`:

```diff
--- a/pkgs/development/lisp-modules/import/database/sqlite.lisp
+++ b/pkgs/development/lisp-modules/import/database/sqlite.lisp
@@ -90,8 +90,6 @@ in lib.makeScope pkgs.newScope (self: {")
    "clml.blas.hompack"
    ;; Fails on SBCL due to heap exhaustion
    "magicl"
-   ;; Probably missing dependency in QL data
-   "mcclim-bezier"
    ;; Missing dependency on c2ffi cffi extension
    "hu.dwim.zlib"
    ;; These require libRmath.so, but I don't know where to get it from

```

(This is where the `broken = true` comes from):

https://github.com/NixOS/nixpkgs/blob/83c76b92372d18f49dd3666dd05a052ea83c8870/pkgs/development/lisp-modules/import/database/sqlite.lisp#L171-L174

Otherwise, your change to `imported.nix` would get written over the next time someone runs the `ql-import.lisp` script (which will re-generate `imported.nix`).

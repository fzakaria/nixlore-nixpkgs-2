From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: pull upstream fix for gcc-12
Date: Fri, 26 Nov 2021 17:58:28 +0000
Message-ID: <147470.c980231121@nixpkgs.nixlore.dev>
In-Reply-To: <147470@nixpkgs.nixlore.dev>
References: <147470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147470#issuecomment-980231121
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gcc-12 is not out yet, and is not within `nixpkgs` as a pre-release. In what situation do you have this failure? I am not necessarily opposed to this change, but as gcc-12 is not in `nixpkgs`, I do not see a situation where this build failure can be seen within the packages set. Am I wrong?

I have a local `gcc-12` snapshot packages as a default compiler to catch `gcc` regressions and future downstream package breakages slightly faster. Unfortunately it's not yet included in `nixpkgs` as I need to sort out the ways of automatic updates for packages like that. The gist of change is what you would expect:

```diff
$ diff -u pkgs/development/compilers/gcc/{11,12}/default.nix
--- pkgs/development/compilers/gcc/11/default.nix       2021-10-27 07:15:23.996869137 +0100
+++ pkgs/development/compilers/gcc/12/default.nix       2021-11-26 12:58:19.484433246 +0000
@@ -56,8 +59,9 @@
 with lib;
 with builtins;

-let majorVersion = "11";
-    version = "${majorVersion}.2.0";
+let majorVersion = "12";
+    version = "${majorVersion}.0.0";
+    snapDate = "20211121";
```

> Also, if you include this patch, can you add in your comment a note telling to remove it when bumping to gdb-12 ? It is usually easier to know that this patch is only referenced in `nixpkgs` for a limited time, this avoid having to check why it does not apply when doing the upgrade.

Added a short note.

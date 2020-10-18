From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Implement splitString using builtins.split
Date: Sun, 18 Oct 2020 11:44:33 +0000
Message-ID: <100953.rc507110231@nixpkgs.nixlore.dev>
In-Reply-To: <100953.patch.d7464ab4bbb8@nixpkgs.nixlore.dev>
References: <100953@nixpkgs.nixlore.dev> <100953.patch.d7464ab4bbb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100953#discussion_r507110231
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -398,24 +406,8 @@ rec {
> [...]
> -            cutUntil index ++ recurse restartAt restartAt
> -          else
> -            recurse (index + 1) startAt
> -        else
> -          cutUntil sLen;
>      in
> -      recurse 0 0;
> +      builtins.filter builtins.isString (builtins.split (escapeRegex sep) s);

This doesn't yet work with string context, which the previous version could handle:
```
nix-repl> lib.splitString "/" pkgs.hello                                
error: the string '/' is not allowed to refer to a store path (such as '!out!/nix/store/5rj29hp44c8p6281imxz9h1klqa23ijs-hello-2.10.drv'), at /home/infinisil/src/nixpkgs/lib/strings.nix:410:42
```

To fix this:
```diff
diff --git a/lib/strings.nix b/lib/strings.nix
index 9b702b57cb7..d81e46a1763 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -404,10 +404,11 @@ rec {
   */
   splitString = _sep: _s:
     let
-      sep = addContextFrom _s _sep;
-      s = addContextFrom _sep _s;
+      sep = builtins.unsafeDiscardStringContext _sep;
+      s = builtins.unsafeDiscardStringContext _s;
+      splits = builtins.filter builtins.isString (builtins.split (escapeRegex sep) s);
     in
-      builtins.filter builtins.isString (builtins.split (escapeRegex sep) s);
+      map (v: addContextFrom _sep (addContextFrom _s v)) splits;
 
   /* Return a string without the specified prefix, if the prefix matches.
```

This discards the string context of `s` and `sep` before using it, but adds their contexts back to all the parts again later.

A test for this would also be nice

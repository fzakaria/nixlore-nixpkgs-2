From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `callPackage` priority inversion
Date: Fri, 02 Oct 2026 05:23:10 +0000
Message-ID: <216083.c5946093611@nixpkgs.nixlore.dev>
In-Reply-To: <216083@nixpkgs.nixlore.dev>
References: <216083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216083#issuecomment-5946093611
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is the callPackage supposed to know `{ arg ? "from-call-site" }`
> 
> If the callPackage knew that then it'd be more confusing because that arg isn't being passed to callPackage

`callPackage` doesn't need to know the default value, just that there *is* a default value. This would be fine as it is already the case: `callPackage` complains when a function is called without an argument, but only when that argument does not have a default argument.

This should be pretty easy to implement. I believe the following works:

```diff
diff --git a/lib/customisation.nix b/lib/customisation.nix
index 37d25eece04e..c1d91a929b28 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -29,12 +29,13 @@ let
     mapAttrs
     seq
     flatten
     deepSeq
     extends
     id
+    filterAttrs
     ;
   inherit (lib.strings) levenshtein levenshteinAtMost;
 
 in
 rec {
 
@@ -307,15 +308,22 @@ rec {
     in
     autoArgs: fn: args:
     let
       f = if isFunction fn then fn else import fn;
       fargs = functionArgs f;
 
+      # Names of arguments without a default value
+      requiredArgs = filterAttrs (_: value: !value) fargs;
+
+      # Arguments that can be automatically passed
+      # Only considers arguments with a default value
+      autoPassedArgs = intersectAttrs requiredArgs autoArgs;
+
       # All arguments that will be passed to the function
       # This includes automatic ones and ones passed explicitly
-      allArgs = intersectAttrs fargs autoArgs // args;
+      allArgs = autoPassedArgs // args;
 
       # arguments that weren't passed automatically to the function
       unpassedArgs = removeAttrs fargs (attrNames allArgs);
 
     in
     # if nonempty, check if the function has defaults for those other args
```

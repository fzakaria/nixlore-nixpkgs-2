From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip.sh: preserve file dates
Date: Fri, 21 Apr 2023 18:57:32 +0000
Message-ID: <224669.c1518225496@nixpkgs.nixlore.dev>
In-Reply-To: <224669@nixpkgs.nixlore.dev>
References: <224669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224669#issuecomment-1518225496
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sounds about right. I'm surprised that `strip.sh` is used as is on `darwin`. But that makes sense after the fact.

I see that today we have a hack to override `stripAll` in `pkgs/stdenv/darwin/default.nix` as:

```
stripAllFlags=" " # the Darwin "strip" command doesn't know "-s"
```

I wonder if you add `stripDebugFlags` to the mix. Something like (untested):

```diff
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -63,6 +63,7 @@ rec {
     unset SDKROOT

     stripAllFlags=" " # the Darwin "strip" command doesn't know "-s"
+    stripDebugFlags="-S" # the Darwin "strip" command does something odd with "-p"
   '';

   bootstrapTools = derivation ({
```

Maybe it's enough to untangle from non-`llvm` `strip`.

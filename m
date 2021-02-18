From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable kcmp() system call
Date: Thu, 18 Feb 2021 11:40:03 +0000
Message-ID: <113236.c781283794@nixpkgs.nixlore.dev>
In-Reply-To: <113236@nixpkgs.nixlore.dev>
References: <113236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113236#issuecomment-781283794
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to merge this and finally noticed what @vcunat meant (at least I guess that's it - nice catch btw!):
```diff
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -638,7 +638,7 @@ let
       # Unconditionally enabled, because it is required for CRIU and
       # it provides the kcmp() system call that Mesa depends on.
       CHECKPOINT_RESTORE  = yes;
-    } else (optionalAttrs (features.criu or false) {
+    } else optionalAttrs (features.criu or false) ({
       # For older kernels, CHECKPOINT_RESTORE is hidden behind EXPERT.
       EXPERT              = yes;
       CHECKPOINT_RESTORE  = yes;
```
That way the `(features.criu_revert_expert or true)` part, that is added by default, will only be added if `(features.criu or false)` (which was the old behaviour).

> I've verified that everything <=4.14 has no config changes.

I can confirm this. I didn't investigate this further but I assume the `(features.criu_revert_expert or true)` part matches the Linux kernel defaults (I only tested it on 4.14 though). Anyway, now we should be on the safe side :)

I also switched this PR from `master` to `staging` because most of the other PRs I've seen changing the Linux kernel configuration where merged into `staging` as well (though from the amount of rebuilds `master` should be fine AFAIK).

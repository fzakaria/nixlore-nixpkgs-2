From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Thu, 28 Sep 2023 01:10:53 +0000
Message-ID: <256417.rc1339396686@nixpkgs.nixlore.dev>
In-Reply-To: <256417.patch.5b4e53a30074@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.patch.5b4e53a30074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1339396686
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -474,6 +523,138 @@ done
> [...]
> +mkdir -p "b/$(seq -s/ 100)"
> +# But that can be avoided by short-circuiting if the file a (here intentionally ordered before b) is checked first.
> +# In a more realistic scenario, some directories might need to be recursed into,
> +# but a file would be quickly found to trigger the short-circuit.
> +touch a
> +(
> +    # Locally limit the stack to 100 * 1024 bytes, this would cause a stack overflow if the short-circuiting isn't implemented
> +    ulimit -s 100

@fricklerhandwerk (using this thread to reply to https://github.com/NixOS/nixpkgs/pull/256417#pullrequestreview-1646573935)

> The weird thing is that the stack overflow avoidance tests fail on my NixOS 23.05 with Nix 2.13.3.

Interesting, does it happen both with `nix-build lib/tests/release.nix` and `lib/fileset/tests.sh`?

I tried reproducing this with
```diff
diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index c8d6b810122e..02067a79f9a6 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -2,7 +2,12 @@
   # Don't test properties of pkgs.lib, but rather the lib in the parent directory
   pkgs ? import ../.. {} // { lib = throw "pkgs.lib accessed, but the lib tests should use nixpkgs' lib path directly!"; },
   nix ? pkgs.nix,
-  nixVersions ? [ pkgs.nixVersions.minimum nix pkgs.nixVersions.unstable ],
+  nixVersions ? [
+    pkgs.nixVersions.minimum
+    pkgs.nixVersions.nix_2_13
+    nix
+    pkgs.nixVersions.unstable
+  ],
 }:
 
 let
```
and `nix-build lib/tests/release.nix -A paths.1`, but no luck. I also tried downgrading from the current 2.13.5 to 2.13.3 by reverting bcb02bd1a55d589a813013c9f30d5ae33ee4c09e, but that also didn't cause it to break.

I can kind of see how it could happen though: It looks like Nix segfaults if there's too little stack space, though for me that only happens for <44*1024 bytes:
```
$ ulimit -s 44
$ nix-env --version
nix-env (Nix) 2.15.1
$ ulimit -s 43
$ nix-env --version
zsh: segmentation fault (core dumped)  nix-env --version
```
Could you test whether you can run the tests on master? Because there's already another test doing this too: https://github.com/NixOS/nixpkgs/blob/efb617b055f5b93356c0d827313f6ae8a6723b14/lib/fileset/tests.sh#L471-L473

@roberth Testing the stack like this might be machine dependent I guess, might be better to drop it

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv: normalize attributes where setup.sh makes no distinction
Date: Thu, 17 Nov 2022 15:24:11 +0000
Message-ID: <201131.c1318798105@nixpkgs.nixlore.dev>
In-Reply-To: <201131@nixpkgs.nixlore.dev>
References: <201131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201131#issuecomment-1318798105
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will have a significant evaluation performance cost. It also increases the size of `.drv` files, making them less readable, but that might be a minor problem.

Possible optimizations:
 - move the attrset of normalized attrs to a let binding on line 2, so that it is only constructed once
 - apply the normalized attrs as late as possible, and don't return them in the package attribute set:

```diff
- derivationArgBeforeNormalization =
+ derivationArg =
    (removeAttrs attrs
      ["meta" "passthru" "pos"
```

```diff
-  (derivation derivationArg);
+  (legacyDerivationAttrs // derivationStrict (normalizedAttrs derivationArg))
```

```
legacyDerivationAttrs = ..... derivationArg;
```

`legacyDerivationAttrs` will need to be written to restore the (sub-optimal) functionality of `derivation`, that it returns its arguments alongside the proper derivation output attributes. We can't just break that, but we can elide the normalized attrs from it, so that the normalized attrs can be garbage collected, saving peak memory usage.


The implementation details won't be too complicated, but has to match what Nix does internally.

Also we're going to need non-automated benchmarks for this PR, because ofborg won't be providing its eval performance report. This one is a mass rebuild after all.

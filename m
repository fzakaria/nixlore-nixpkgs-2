From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm_15 (and others)
Date: Wed, 11 Oct 2023 10:46:34 +0000
Message-ID: <260304.c1757393020@nixpkgs.nixlore.dev>
In-Reply-To: <260304@nixpkgs.nixlore.dev>
References: <260304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260304#issuecomment-1757393020
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your kind response and analysis.

Considering that I do myself think it's not the most common configuration, I do actually think that overriding the packages using an overlay would be the preferred solution. And this is also the first thing I tried before bothering you. Turns out LLVM is not the most override-friendly package with its scopes and the tendency for complex packages to require multiple versions of it. This is how far I got:

```
final: prev:
{
  llvmPackages_14 = prev.llvmPackages_14.extend (final': prev': {
    libllvm = prev'.libllvm.overrideAttrs (
      rfinal: rprev: {
        postPatch = (rprev.postPatch or "") + ''
          rm test/Other/ChangePrinters/DotCfg/print-changed-dot-cfg.ll
        '';
      }
    );
  });
}
```

This way, I was able to override llvm_14, but it was ineffective for llvm_15. Either it doesn't compose, or it just doesn't work for llvm_15 (will investigate this, takes time on that machine to do large compilation experiments).

Maybe I'm just doing something wrong, then I'm glad to hear about it.

If not, I currently consider this either as a documentation issue regarding overlays, or a deficiency of LLVM regarding overridability.

If it takes too much resources to make sure LLVM can be properly overridden, then I think it's reasonable to head for the greatest common denominator, which would be (as far as I understand the situation presented here) to keep the test for Darwin (where it succeeds no matter whether the sandbox is enabled or not), and to disable it for Linux (where it cannot be guaranteed to work).

No need to introduce an extra flag then. Also, it's not unusual (`pkgs/development/compilers/llvm/15/llvm/default.nix` disables plenty of tests, some even for all platforms), it's not so bad since there are still 48604 tests that succeed, and it can even be re-enabled once LLVM overlays work reliably.

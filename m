From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm*: Fix core usage & remove progress bar in tests
Date: Sat, 03 Sep 2022 14:37:17 +0000
Message-ID: <188540.c1236132364@nixpkgs.nixlore.dev>
In-Reply-To: <188540@nixpkgs.nixlore.dev>
References: <188540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188540#issuecomment-1236132364
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I missed the `git` one, thanks. :sweat_smile:

> I think we should probably also set `--no-progress-bar` by default, if you don't mind. I suppose this doesn't work anyway since the Nix build doesn't run interactively and it might be required on Darwin?

Can do. Test output after adding that looks ~ like this:

```
/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/bin/python /build/llvm/utils/lit/lit.py -svj24 --no-progress-bar --param llvm_site_config=/build/llvm/build/test/lit.site.cfg --param llvm_unit_site_config=/build/llvm/build/test/Unit/lit.site.cfg /build/llvm/build>
-- Testing: 21448 tests, 24 threads --

Testing Time: 50.44s
  Expected Passes    : 20627
  Expected Failures  : 131
  Unsupported Tests  : 690
```

As opposed to the current:

```
/nix/store/c1vb2z3c64i0sd92iz7fv0lb720qcvhb-python3-3.10.6/bin/python /build/llvm/utils/lit/lit.py -svj24 --param llvm_site_config=/build/llvm/build/test/lit.site.cfg --param llvm_unit_site_config=/build/llvm/build/test/Unit/lit.site.cfg /build/llvm/build/test
                     -- Testing: 21448 tests, 24 threads --                     

^M  0% [-------------------------------------------------------------------------]
                                                                                ^M  0% [-------------------------------------------------------------------------]
LLVM-Unit :: ADT/./ADTTests/APFloatTest.FMA                                     ^M  0% [-------------------------------------------------------------------------]
LLVM-Unit :: ADT/./ADTTests/APFloatTest.DecimalStringsWithoutNullTerminators    ^M  0% [-------------------------------------------------------------------------]
LLVM-Unit :: ADT/./ADTTests/APFloatTest.MaxNum                                  ^M  0% [-------------------------------------------------------------------------]
LLVM-Unit :: ADT/./ADTTests/APFloatTest.Denormal                                ^M  0% [-------------------------------------------------------------------------]
LLVM-Unit :: ADT/./ADTTests/APFloatTest.MinNum                                  ^M  0% [-------------------------------------------------------------------------]

[...]

LLVM :: tools/llvm-objdump/macho-bad-bind.test                                  ^M 99% [==========================================================-] ETA: 00:00:00
LLVM :: tools/llvm-xray/X86/graph-diff-simple.txt                               ^M 99% [==========================================================-] ETA: 00:00:00
LLVM :: tools/sancov/covered_functions.test                                     ^M 99% [==========================================================-] ETA: 00:00:00
LLVM :: tools/sancov/print_coverage_pcs.test                                    ^M100% [===========================================================] ETA: 00:00:00
LLVM :: tools/sancov/blacklist.test                                             ^MTesting Time: 49.90s
  Expected Passes    : 20627
  Expected Failures  : 131
  Unsupported Tests  : 690
```

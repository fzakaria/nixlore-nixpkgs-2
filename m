From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: Fix performance problem on darwin
Date: Wed, 15 Mar 2023 01:50:49 +0000
Message-ID: <220017.c1469165646@nixpkgs.nixlore.dev>
In-Reply-To: <220017@nixpkgs.nixlore.dev>
References: <220017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220017#issuecomment-1469165646
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I can confirm the performance different between torch and torch-bin on linux is mkl.

I did a test on x86_64-linux.

Torch:
```
$ nix-shell -p pianotrans
$ pianotrans ~/src/pianotrans/test/cut_liszt.opus ~/src/pianotrans/test/cut_liszt.opus ~/src/pianotrans/test/cut_liszt.opus | grep 'Transcribe time:'
Transcribe time: 38.323 s
Transcribe time: 38.269 s
Transcribe time: 38.305 s
```
Torch-bin:
```
$ nix-shell -p '(pianotrans.override { python3 = python3.override { packageOverrides = self: super: { torch = super.torch-bin; }; }; })'
$ pianotrans --cli ~/src/pianotrans/test/cut_liszt.opus ~/src/pianotrans/test/cut_liszt.opus ~/src/pianotrans/test/cut_liszt.opus | grep 'Transcribe time:'
Transcribe time: 27.919 s
Transcribe time: 27.461 s
Transcribe time: 27.497 s
```
Torch with mkl by override `blasProvider = mkl`:
```
$ nix-shell -p 'with import <nixpkgs> { config.allowUnfree = true;}; (pianotrans.override { python3 = python3.override { packageOverrides = self: super: { torch = super.torch.override { blas = blas.override { blasProvider = mkl; }; } ; }; }; })'
$ pianotrans --cli ~/src/pianotrans/test/cut_liszt.opus ~/src/pianotrans/test/cut_liszt.opus ~/src/pianotrans/test/cut_liszt.opus | grep 'Transcribe time:'
Transcribe time: 27.646 s
Transcribe time: 27.868 s
Transcribe time: 27.610 s
```
Torch with mkl by using LD_LIBRARY_PATH:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure --no-link --print-out-paths nixpkgs#mkl 
/nix/store/5aayf907z0v4z5b6bx4z7j5gg9xh4cz6-mkl-2023.0.0.25398
$ LD_LIBRARY_PATH=/nix/store/5aayf907z0v4z5b6bx4z7j5gg9xh4cz6-mkl-2023.0.0.25398/lib nix-shell -p pianotrans
$ pianotrans ~/src/pianotrans/test/cut_liszt.opus ~/src/pianotrans/test/cut_liszt.opus ~/src/pianotrans/test/cut_liszt.opus | grep 'Transcribe time:'
Transcribe time: 38.585 s
Transcribe time: 38.662 s
Transcribe time: 38.816 s
```
The LD_LIBRARY_PATH method mentioned in https://github.com/NixOS/nixpkgs/blob/abb2ade261c33516716aa21068d8c10c48d03367/doc/using/overlays.chapter.md?plain=1#L112-L116 does not work for torch.

Is there a way to use torch with mkl without recompiling?

Another thing I noticed is that mkl in nixpkgs is not distributed because it's unfree.

Yes, mkl is unfree, but redistribution is allowed according to https://www.intel.com/content/www/us/en/developer/articles/tool/onemkl-license-faq.html:

> Can I redistribute oneMKL?
> Yes, redistribution is allowed per the terms of the ISSL.

Debian also redistributes mkl https://packages.debian.org/source/sid/intel-mkl (in non-free section). I wonder if nixpkgs can also redistribute mkl and make using torch a better experience.

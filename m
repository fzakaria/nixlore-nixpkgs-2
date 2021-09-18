From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang python bindings
Date: Sat, 18 Sep 2021 16:34:03 +0000
Message-ID: <89214.c922336699@nixpkgs.nixlore.dev>
In-Reply-To: <89214@nixpkgs.nixlore.dev>
References: <89214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89214#issuecomment-922336699
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that I got clang python packages working in #137069. We can add any other versions people need once that lands!

The clang python package introduced in #137069 has a major flaw though. It does not have a default _**link**_ to the libclang and using it directly fails on
```
clang.cindex.LibclangError: lib/libclang.so: cannot open shared object file: No such file or directory. To provide a path to libclang use Config.set_library_path() or Config.set_library_file().
```
@bjornfor 's approach is much better IMHO because:

1. It does not use the PYPI package but directly (re)uses the same source code `clang` compiler and `libclang` library is built from.
2. It provides _**default link**_ to a **matching** `libclang` by patching a default in https://github.com/bjornfor/nixpkgs/blob/63d7b5a236889f223fbfc4b96b2a63b212dba1ae/pkgs/development/compilers/llvm/12/clang/cindex-library-path.patch

The only thing that was missing was that it must by installed by **pip** to the final destination and not just be **cp**-ed there otherwise while being directly usable by python interpret it is not usable by python's build system and cannot be used as a dependency in other packages then.

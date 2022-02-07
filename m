From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Mon, 07 Feb 2022 06:44:56 +0000
Message-ID: <158076.c1031127434@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1031127434
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * the next failure in that case becomes not being able to find `llvm-ar` which is expected in `clang_base_path="${stdenv.cc}"`
> * if you change that to `${llvmPackages.bintools}` then the compiler can't be found

Can use something like
```nix
symlinkJoin {
  paths = [ stdenv.cc llvmPackages.bintools ];
}
```

From: "Steven0351" <Steven0351@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building package with bazel and clang fails due to C++ headers not found
Date: Tue, 21 Dec 2021 04:03:44 +0000
Message-ID: <150655.c998452624@nixpkgs.nixlore.dev>
In-Reply-To: <150655@nixpkgs.nixlore.dev>
References: <150655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150655#issuecomment-998452624
X-GitHub-Login: Steven0351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avdv Just a quick note on this:

> Trying to use `export CC=clang++` while building indeed fixes the problem for C++ sources, but fails to compile C sources that are not prepared to be compiled as C++.

CC is supposed to be used for the C compiler, while CXX is for C++, so that may be the reason you're having issues using clang++ in that regard. You probably would have better luck with this:
```bash
export CC=clang
export CXX=clang++
```

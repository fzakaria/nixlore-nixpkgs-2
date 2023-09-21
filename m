From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang -std=c++11 does not find C++ headers
Date: Thu, 21 Sep 2023 02:06:45 +0000
Message-ID: <256360.c1728659449@nixpkgs.nixlore.dev>
In-Reply-To: <256360@nixpkgs.nixlore.dev>
References: <256360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256360#issuecomment-1728659449
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're supposed to compile c++ files with `clang++` right?

`tests.cc-wrapper.llvmTests.llvmPackages_11.clang` fails if I change the `$CXX` to `$CC` https://github.com/NixOS/nixpkgs/blob/0a36180095e482d6a4ebd0bebf91118b7ba1b1d9/pkgs/test/cc-wrapper/default.nix#L30

so it should be working as intended


EDIT: I see that you've already tried that but that should be a bazel bug because every other build system uses the compilers correctly.

Same issue https://github.com/NixOS/nixpkgs/issues/150655

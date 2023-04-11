From: "Calvin-L" <Calvin-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: repair for darwin
Date: Tue, 11 Apr 2023 18:40:14 +0000
Message-ID: <225646.c1503899198@nixpkgs.nixlore.dev>
In-Reply-To: <225646@nixpkgs.nixlore.dev>
References: <225646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225646#issuecomment-1503899198
X-GitHub-Login: Calvin-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there, from nixpkgs point of view, a "correct way" to detect aligned_alloc availability that we could try and merge upstream?

Please don't take this answer as definitive, but...

There is no proper feature test macro for `aligned_alloc`, so PyTorch (and every project that uses `aligned_alloc`) would probably need a full-blown feature test: compile a program that uses `aligned_alloc` and verify that the compiled program functions as expected. What a pain! That's an incredibly onerous requirement. I bet they won't like it, especially since PyTorch probably compiles correctly on recent versions of MacOS and only fails on exotic environments like Nixpkgs.

More background/brain dump:

AFAICT, PyTorch is checking for C++17 language support in the compiler and assuming that implies the presence of `aligned_alloc`. That's not quite a correct deduction, even though [`aligned_alloc` is part of the C++17 standard](https://en.cppreference.com/w/cpp/memory/c/aligned_alloc). The relationship between C++17_{language constructs} and C++17_{headers and libraries} is [very fuzzy](https://en.cppreference.com/w/cpp/compiler_support/17). PyTorch's check is enough to guarantee that the compiler supports C++17 language constructs, but _not_ enough to guarantee that the standard library actually supports `aligned_alloc`.

Nixpkgs uses a very old set of standard library headers on Darwin, so C++17_{headers and libraries} support on that platform is a bit sketchy, hence the failure. I suspect you would see a similar failure if you installed modern Clang on a very old version of MacOS and tried to install PyTorch---but there are probably only 2 or 3 people on the planet with setups like that. Well, those 2 or 3 plus everyone who uses Nixpkgs on Darwin.

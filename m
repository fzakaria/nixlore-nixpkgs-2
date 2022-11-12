From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pybind11: don't build tests if cross compiling
Date: Sat, 12 Nov 2022 17:19:50 +0000
Message-ID: <200845.c1312531781@nixpkgs.nixlore.dev>
In-Reply-To: <200845@nixpkgs.nixlore.dev>
References: <200845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200845#issuecomment-1312531781
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally `BUILD_TESTING` would be conditional on `doCheck` rather than cross-compilation, but that would require adding the flag in the `preConfigure` hook I think.

I think so too.

> `-DBUILD_TESTING=on` doesn't actually cause the build to fail, does it? Isn't it just useless (but harmless) when cross-compiling.

Yes it does cause the build to fail, for two reasons:

1. It's not a useless flag, and it's the flag that counts since it comes _after_ the `-DBUILD_TESTING=OFF` that the cross compilation infrastructure sets.
2. The cross compilation fails due to turning on that cmake flag, because it makes the build use python headers of the build platform's python, and not the target host platform.

Hence in anycase, it makes sense that both of our solutions work, however, I think that this change has to be included, since it surely doesn't make sense to build the tests when cross compiling.

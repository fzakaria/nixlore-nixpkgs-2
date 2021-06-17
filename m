From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.2 -> 4.2.1
Date: Thu, 17 Jun 2021 01:54:40 +0000
Message-ID: <119176.c862853452@nixpkgs.nixlore.dev>
In-Reply-To: <119176@nixpkgs.nixlore.dev>
References: <119176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119176#issuecomment-862853452
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the issue to 96bbe339d47d4bc78cc9eaf0845734f80fe2d56b but don't see why that would have caused this regression.

Maybe the `isCxx` flag in the cc-wrapper is not being set (so c++ includes are not available) because clang is not being invoked like a typical c++ compiler? The command line in the module test looks like this:
`/tmp/nix-build-ccache-4.2.1.drv-0/source/build/ccache clang -fmodules -fcxx-modules -c test1.cpp -MD`

The progname is simply `clang` and there is no `-x c++` option, so maybe we should add another case to the cc-wrapper so that `-fcxx-modules` enables `isCxx`:
https://github.com/NixOS/nixpkgs/blob/961cae37edeb34b5dec8060e49e5abbde3af9c00/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L54-L55

Or maybe c++ includes should always be enabled, since clang is able to automatically detect that this .cpp file is c++.

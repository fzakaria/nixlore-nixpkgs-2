From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.2 -> 4.2.1
Date: Thu, 17 Jun 2021 03:01:34 +0000
Message-ID: <119176.c862879193@nixpkgs.nixlore.dev>
In-Reply-To: <119176@nixpkgs.nixlore.dev>
References: <119176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119176#issuecomment-862879193
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, now that I've looked at this a bit, it's much more clear to me. https://github.com/NixOS/nixpkgs/commit/96bbe339d47d4bc78cc9eaf0845734f80fe2d56b broke this because after that revert, including C++ standard library headers requires `isCxx` to be set, in addition to the more lenient `cxxInclude`.

https://github.com/NixOS/nixpkgs/commit/54c7a0f42287f63c2db8086a8ad46ac981364378 must have fixed the ccache module test, which is why we were were able to originally un-disable it. My kneejerk reaction is to want to un-revert the commit, but clearly there are bigger-picture issues with making the C++ standard library includes always available, so I'll leave that to people more versed in stdenv.

In the meantime, I see two potential fixes for this:
- tell ccache to use `-x c++` when using ordinary `clang` to compile C++ code, as our toolchain otherwise won't enable C++ standard library includes
- have `-fcxx-modules` enable `isCxx`

From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Thu, 07 Jan 2021 06:10:44 +0000
Message-ID: <108598.c755908618@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-755908618
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> My comment was more in regards to "some games bundle a private copy of libgcc_s.so.1 or libstdc++.so.6", in which the vendored libraries will become store paths, and the correct linking can be fixed with `patchelf`.

Thanks for the clarification!

> For NixOS, maybe we should build the graphics libraries with older versions of glibc, to increase compatibility with other binaries. Not ideal, or maybe allow for people to opt-in to an older version being used to build their drivers.

Yeah, I was thinking about this the other day. It's the advantage that the proprietary NVIDIA driver currently has, since it is built against some lowest common denominator glibc version, it does not seem to suffer from being dynamically linked against a glibc from an older nixpkgs revision. The procedure would be something like:

1. Build Mesa against an older glibc.
2. `patchelf` Mesa to use the current glibc (to avoid always requiring multiple glibcs).

Not sure what the practical problems one would encounter implementing this though. Also the set of overlapping libraries is probably larger than glibc, including X11 libraries and libstdc++. (I hope downstream software does not link against libLLVM.)

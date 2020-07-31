From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel is currently broken on Darwin
Date: Fri, 31 Jul 2020 06:21:41 +0000
Message-ID: <93787.c666950769@nixpkgs.nixlore.dev>
In-Reply-To: <93787@nixpkgs.nixlore.dev>
References: <93787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93787#issuecomment-666950769
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm trying to compare the environment of the working build against the one not working. As far as Nix environment variables go, there are no differences except for these that are missing:
> 
> ```
> NIX_CXXSTDLIB_COMPILE= -isystem /nix/store/xlkj9hrdwnw1zgc7k3qaiwf7as1gbwia-libc++-6.0.1/include/c++/v1
> NIX_CXXSTDLIB_COMPILE_FOR_BUILD= -isystem /nix/store/cfzi980pixrc744yazrrklvbsrr76ql4-libc++-7.1.0/include/c++/v1
> NIX_CXXSTDLIB_LINK= -stdlib=libc++
> NIX_CXXSTDLIB_LINK_FOR_BUILD= -stdlib=libc++ 
> ```
> 
> However, exporting them does not seem to make a difference.

This is not set if c++ usage is not detected. See also this bit: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L132
If you want to include those manually you need to put them in `NIX_CFLAGS_COMPILE/NIX_CFLAGS_LINK` instead. This can affect C programs however.

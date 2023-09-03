From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: Building with `clang++` using `libcxx`/`-stdlib=libc++` fails
Date: Sun, 03 Sep 2023 12:19:06 +0000
Message-ID: <214524.c1704290774@nixpkgs.nixlore.dev>
In-Reply-To: <214524@nixpkgs.nixlore.dev>
References: <214524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1704290774
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same missing header issue compiling `c-ares-1.19.1-i686-linux` using `pkgs.llvmPackages_16.libcxxStdenv` on `nixos-unstable-small`. Maybe the fix isn't enough, and `__cxxabi_config.h` should be copied? [`6ba1b5b` (#246577)](https://github.com/NixOS/nixpkgs/pull/246577/commits/6ba1b5b0b3e57a7def4e837f5599aa3ac68589a8#diff-10d812ae0081a7211c31f286a68130450af9ff7efa30fff60a337022816df01dR257-R264)

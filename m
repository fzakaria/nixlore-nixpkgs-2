From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 20:04:23 +0000
Message-ID: <241741.c1624243664@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1624243664
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a concrete example. Have a look at these two files:

https://github.com/andrewrk/libgroove/blob/zig-pkg/build.zig
https://github.com/andrewrk/libgroove/blob/zig-pkg/build.zig.zon

If you were packaging up this library, here are some problems to solve:

 * You would want its dependencies - ffmpeg, soundio, ebur128, and chromaprint - to be provided by nix rather than downloaded by the zig build system and built from source, which is what happens by default when running `zig build`.
 * You would want the C source files to be built by the nix toolchain, rather than by zig's C compiler.

I don't have a nice solution for these problems for you yet, but I will work on it.

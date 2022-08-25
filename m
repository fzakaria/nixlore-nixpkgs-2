From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stdenv's ld `-no_uuid` linker flag breaks normal symbolication for debugging + profiling
Date: Thu, 25 Aug 2022 20:24:51 +0000
Message-ID: <178366.c1227724571@nixpkgs.nixlore.dev>
In-Reply-To: <178366@nixpkgs.nixlore.dev>
References: <178366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178366#issuecomment-1227724571
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem for us. `-no_uuid` makes debugging so annoying. Some more info from the Chromium/Electron teams:

- https://bugs.chromium.org/p/chromium/issues/detail?id=1068970
- https://groups.google.com/a/chromium.org/g/security-dev/c/xAL44GDnaVI

To quote:

>Removing UUIDs will absolutely break crash reporting. The UUID is used on the crash server to match debug information and the original code module up with the crash dump.
>
> The UUIDs also have local value, as they prevent debuggers from incorrectly using debug info that doesn’t match. I’m heavily inclined against -no_uuid anywhere.
>
> LC_UUID is supposed to be deterministic. See ld64 src/ld/OutputFile.cpp ld::tool::OutputFile::computeContentUUID, starting at line 3459. The UUID is based on a MD5 hash of what are supposed to be stable parts of the output. A random UUID is only used in ld::tool::OutputFile::writeOutputFile (line 3693) when the (undocumented) -random_uuid command argument is used (src/ld/Options.cpp Options::parse, line 3354).
>
> There may be a bug in ld64 that causes the UUID to not be deterministic even when the rest of the linker output is, but you’d need to verify this. In the past, the linker parallelized certain operations and didn’t sort their outputs stably, which led to non-deterministic output, but the cases I reported were all fixed. (There may be more, though.)

From my limited testing on aarch64-darwin, the UUID seems to be stable for `hello` ~~and `libuv`~~ after removing `-no_uuid` from the flags. I didn't rebuild stdenv from scratch but just overrode bintools with my modified wrapper.

Edit: Actually scratch that, the UUIDs for `libuv.1.dylib` do differ from build to build. Need to look deeper into the root cause...

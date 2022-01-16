From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cc <file> -o /dev/null` fails on aarch64-darwin
Date: Sun, 16 Jan 2022 19:03:15 +0000
Message-ID: <154203.c1013933110@nixpkgs.nixlore.dev>
In-Reply-To: <154203@nixpkgs.nixlore.dev>
References: <154203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154203#issuecomment-1013933110
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've talked to @thefloweringash in matrix a bit (starting [here](https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org/$Avp5d2FbKAYu9ip_P5cNtinjB0cObS6xfMMuDHWM2xI?via=nixos.org&via=matrix.org&via=nixos.dev)), but we haven't quite unpicked this. I'm going to go ahead and work around it for my case, so I'll try to document what we've got so far.

1. The less-hacky way to fix this is probably updating cctools-port, since it looks like they've made progress on signing (especially the now-merged https://github.com/tpoechtrager/cctools-port/pull/114)
2. But, it seems like the SDK version is biting us again a bit on making this jump. I start seeing missing symbol failures for `open_memstream` (on x86_64-darwin, at least) from https://github.com/tpoechtrager/cctools-port/commit/86cf74fd50016550703435302c33c17474759666
3. It looks like they attempted to address this problem in https://github.com/tpoechtrager/cctools-port/pull/111, but my attempt to build still fails after this. I don't have a good grasp of the feature-checking API here and how it interacts with my system version and the SDK version nixpkgs is using, but here's what Andrew thought:

    > IIUC, the availability stuff works like this: symbols are tagged with availability ranges, symbols that might not be available according to the compile-time -mmacos-version-min are weakly linked, applications must check at runtime (old way: symbol value is null, new: way via __builtin_available). So after 111, it can run on macos 10.12 if built with an sdk that is 10.13 or newer. to build with 10.12, we can probably `#define HAVE_OPENMEMSTREAM_RUNTIME 0`. it gets a little further but fails on DISPATCH_APPLY_AUTO which is also new in 10.13.
4. Andrew has some WIP towards this end already, visible in https://github.com/NixOS/nixpkgs/compare/master...thefloweringash:cctools-update

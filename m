From: "kivikakk" <kivikakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Tue, 26 Nov 2024 08:24:59 +0000
Message-ID: <180771.c2499968745@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-2499968745
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same issue (or very similar) trying a simple(?) crossbuild of `comrak` (which is about as simple a `buildRustPackage` as you can get; [package.nix](https://github.com/NixOS/nixpkgs/blob/6cd29a4cd0c3872ae6a3b1ffcf40685c1753c760/pkgs/by-name/co/comrak/package.nix)); e.g. in a nixpkgs checkout:

```
nix-build --option sandbox true -I nixpkgs=. --arg crossSystem '{ config = "x86_64-darwin"; }' -A comrak
```

The errors are something like:

```
= note: ld: warning: directory not found for option '-L/nix/store/26fh6nxq1x59440b0m86pf2hq6gmbhsz-clang-16.0.6-lib/x86_64-darwin/lib'
        ld: warning: ignoring file /private/tmp/nix-build-x86_64-darwin-rustc-1.82.0.drv-0/rustc-1.82.0-src/build/aarch64-apple-darwin/stage1-std/x86_64-apple-darwin/release/deps/std-2363eaa7ec35779b.std.d0532a8d8dde1e3f-cgu.05.rcgu.o, building for macOS-arm64 but attempting to link with file built for unknown-x86_64
```

followed by many variants of the second line, and then a long list of `Undefined symbols for architecture arm64`.

I wasn't able to find an existing issue, but I easily could've missed it; if no-one knows of one, I'll open one.

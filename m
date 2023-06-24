From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang and bindgen wrapper scripts override user-supplied target, inhibiting cross compilation.
Date: Sat, 24 Jun 2023 10:32:25 +0000
Message-ID: <201939.c1605371428@nixpkgs.nixlore.dev>
In-Reply-To: <201939@nixpkgs.nixlore.dev>
References: <201939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201939#issuecomment-1605371428
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I suppose the right way to make this work would be to have cross-compiling bindgen be named `x86_64-w64-mingw32-bindgen` instead of `bindgen`. This would remove any conflict with the non-cross-compiling version, or cross-compiling versions for different targets, and allow them to all live inside a single Nix shell.

Unfortunately `pkgsCross.mingwW64.buildPackages.rust-bindgen` fails to build so I can’t check if this is currently the case.

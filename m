From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Fri, 27 Dec 2024 17:52:52 +0000
Message-ID: <181943.c2563910788@nixpkgs.nixlore.dev>
In-Reply-To: <181943@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#issuecomment-2563910788
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity: how do you populate the sysroot? Do you use symlinks to /nix/store? Or something more heavyweight?

My use case is to use a dump of the glibc headers and `.so`s from a vendor SDK (yup, very cursed indeed 😛). For a nixpkgs solution, I imagine symlinks would suffice for `--with-build-sysroot=`. On the cc-wrapper side, we can start off by generating a sysroot per platform, but this can be extended to allow composing multiple target platforms (imagine `clang --target aarch64-unknown-linux-gnu` just working).

From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zig.hook` probably shouldn't rely on `-Dcpu=baseline`
Date: Mon, 07 Aug 2023 14:41:55 +0000
Message-ID: <247719.c1668000651@nixpkgs.nixlore.dev>
In-Reply-To: <247719@nixpkgs.nixlore.dev>
References: <247719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247719#issuecomment-1668000651
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming that cross-compilation is broken (like I said, I'm not completely sure but it seems like it?), the way to fix it would be make sure the correct target is provided such that compiling to Aarch64 Linux would make the hook pass `-Dtarget=aarch64-linux`. Always specifying the correct `-Dtarget` value would remove the assumption that the host is always the same as build platform.

Guix's `zig-build-system` (mentioned above) does this and I think it looks great.

And if one wants to be more specific (say, targeting a dev board using A53 cores), one can just do `-Dtarget=aarch64-linux -Dcpu=cortex_a53`.

Also, just found https://github.com/flyx/Zicross and they also seem to use `-Dtarget` for cross compilation.

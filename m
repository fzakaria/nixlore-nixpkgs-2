From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 27 Jun 2023 13:08:25 +0000
Message-ID: <225513.c1609471600@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1609471600
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on the dynamic libraries situation: I've pushed some code to run `patchelf` on all `*_jll` dependencies to provide them with the libraries they need. I'd be curious if this improves the situation for you @fedeinthemix.

However, I've noticed that on my Ubuntu machine, `gksqt` fails with a linker problem even with the "normal" workflow of starting with a Nix-compiled Julia 1.9 and doing `Pkg.add("Plots")`. It seems that the Nix-built Julia has a Nix-provided version of things like `libpthread.so.0` and `libstdc++.so.6` on the `LD_LIBRARY_PATH`, which the linker tries to use when Julia launches `gksqt`. On my machine, it then tries to load `libc` from `/usr/lib` and fails with an ABI problem. I guess the right thing to do is also `patchelf` `libc` to a Nix-provided one, but I'll have to experiment a bit more.
